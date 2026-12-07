#!/usr/bin/env bash
# Apply this checkout to the current user's Neovim on Linux.
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
root=${XDG_CONFIG_HOME:-"$HOME/.config"}
mkdir -p -- "$root"
root=$(cd -- "$root" && pwd -P)
target="$root/nvim"
export NVIM_APPNAME=nvim
if ! nvim --clean --headless '+if !has("nvim-0.11.3") | cquit | endif' '+qa'; then
  echo '需要 Neovim 0.11.3 或更高版本。' >&2
  exit 1
fi

# Serialize installs that share the same configuration directory.
exec 9<"$root"
flock 9
if [[ -d "$target" && "$repo/" == "$(cd "$target" && pwd -P)/"* && ! "$target" -ef "$repo" ]]; then
  echo "仓库位于旧配置目录内，请先将仓库移到 $target 之外。" >&2
  exit 1
fi

stage=$(mktemp -d -- "$root/.nvim-apply.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
mkdir -- "$stage/nvim"
ln -s -- "$repo/init.lua" "$repo/lua" "$repo/clang-format-allman.yaml" "$stage/nvim/"
cp -- "$repo/lazyvim.json" "$repo/lazy-lock.json" "$stage/nvim/"

# lazy.nvim may rewrite its lockfile while installing missing plugins. Work on
# a copy, and compare actual checkouts with the lockfile from the repository.
cat > "$stage/restore.lua" <<'LUA'
local function restore()
  local expected = vim.json.decode(table.concat(vim.fn.readfile(vim.env.NVIM_APPLY_SOURCE .. "/lazy-lock.json"), "\n"))
  local plugins = require("lazy.core.config").plugins
  local function changed()
    local names = {}
    for name, pin in pairs(expected) do
      local plugin = assert(plugins[name], "未加载锁定的插件 " .. name)
      local info = require("lazy.manage.git").info(plugin.dir)
      if not info or info.commit ~= pin.commit then
        table.insert(names, name)
      end
    end
    return names
  end
  local names = changed()
  if #names > 0 then
    require("lazy.manage.lock").lock = vim.deepcopy(expected)
    require("lazy").restore({ plugins = names, wait = true, show = false })
    names = changed()
    assert(#names == 0, "插件版本未同步 " .. table.concat(names, ", "))
  end
  for name, plugin in pairs(plugins) do
    for _, task in ipairs(plugin._.tasks or {}) do
      assert(not task:has_errors(), name .. " 未完成 " .. task.name)
    end
  end
  assert(vim.v.errmsg == "", vim.v.errmsg)
  assert(vim.fn.writefile({ "ok" }, vim.fn.stdpath("config") .. "/.verified") == 0)
end
local ok, err = pcall(restore)
if not ok then
  io.stderr:write(tostring(err), "\n")
  vim.cmd("cquit 1")
end
vim.cmd("qa!")
LUA
(
  cd -- "$stage"
  XDG_CONFIG_HOME="$stage" NVIM_APPLY_SOURCE="$repo" nvim --headless -i NONE '+luafile restore.lua' </dev/null 9<&-
)
if [[ ! -f "$stage/nvim/.verified" ]]; then
  echo 'Neovim 在完成插件校验前已退出。' >&2
  exit 1
fi

if [[ ! "$target" -ef "$repo" ]]; then
  ln -s -- "$repo" "$stage/link"
  backup=''
  if [[ -e "$target" || -L "$target" ]]; then
    backup=$(mktemp -d -- "$root/nvim.backup.XXXXXXXX")
    mv -T -- "$target" "$backup/nvim"
    printf '旧配置已备份到 %s/nvim\n' "$backup"
  fi
  if ! mv -T -- "$stage/link" "$target"; then
    if [[ -n "$backup" ]]; then mv -T -- "$backup/nvim" "$target"; fi
    exit 1
  fi
fi
printf '已应用 %s → %s\n' "$target" "$repo"
