-- EPUB reading in Neovim. Requires unzip.
-- epub.nvim wraps text one byte at a time, which splits UTF-8 characters.
-- Load a patched bk module so Chinese books keep intact glyphs and line width.
local function utf8_char_len(s, i)
  local c = s:byte(i)
  if not c then
    return 0
  elseif c < 0x80 then
    return 1
  elseif c < 0xE0 then
    return 2
  elseif c < 0xF0 then
    return 3
  else
    return 4
  end
end

local function wrap_utf8(text, max_cols)
  local lines = {}
  local start = 1
  local end_pos = 1
  local after = 0
  local cols = 0
  local space = false
  local i = 1
  local n = #text

  while i <= n do
    local len = utf8_char_len(text, i)
    if i + len - 1 > n then
      len = 1
    end
    local char = text:sub(i, i + len - 1)
    local width = vim.fn.strdisplaywidth(char)
    cols = cols + width
    local char_end = i + len - 1

    if char == "\n" then
      after = 0
      end_pos = char_end
      space = true
      cols = max_cols + 1
    elseif char == " " then
      after = 0
      end_pos = char_end
      space = true
    elseif char == "-" or char == "—" then
      if cols <= max_cols then
        after = 0
        end_pos = char_end + 1
        space = false
      end
    else
      after = after + width
    end

    if cols > max_cols then
      if cols == after then
        after = width
        end_pos = i
        space = false
      end
      table.insert(lines, { start, end_pos - 1 })
      start = end_pos
      if space then
        start = start + 1
      end
      cols = after
    end

    i = i + len
  end

  if start <= #text then
    table.insert(lines, { start, #text })
  end

  return lines
end

local function load_patched_bk()
  if package.loaded["epub.bk"] and package.loaded["epub.bk"]._utf8_wrap then
    return
  end

  package.preload["epub.wrap_utf8"] = function()
    return wrap_utf8
  end

  local plugin = require("lazy.core.config").plugins["epub.nvim"]
  local path = plugin.dir .. "/lua/epub/bk.lua"
  local src = table.concat(vim.fn.readfile(path), "\n")
  local patched, count = src:gsub(
    "%-%- Helper function to wrap text.-return lines\nend\n",
    "-- Helper function to wrap text\nlocal wrap = require(\"epub.wrap_utf8\")\n\n",
    1
  )
  if count ~= 1 then
    vim.notify("epub.nvim: 未能修补中文折行", vim.log.levels.WARN)
    return
  end

  local chunk, err = load(patched, "@" .. path)
  if not chunk then
    vim.notify("epub.nvim: 折行修补失败 " .. tostring(err), vim.log.levels.WARN)
    return
  end

  local bk = chunk()
  bk._utf8_wrap = true
  package.loaded["epub.bk"] = bk
end

return {
  {
    "CrystalDime/epub.nvim",
    opts = {
      auto_open = true,
    },
    config = function(_, opts)
      load_patched_bk()
      require("epub").setup(opts)
    end,
  },
}
