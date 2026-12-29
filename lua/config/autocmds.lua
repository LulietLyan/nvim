--- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd({"FileType"}, {
    pattern = {"c", "cpp", "md", "txt", "c.snippets", "cpp.snippets"},
    callback = function()
        vim.b.autoformat = true
        vim.opt_local.expandtab = true
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
    end,
})

-- Target window opacity is 0.85. Neovim itself only clears highlight
-- backgrounds; the local terminal supplies the remaining translucency.
local transparent_groups = {
  "Normal",
  "NormalNC",
  "NormalSB",
  "NormalFloat",
  "FloatBorder",
  "FloatTitle",
  "SignColumn",
  "EndOfBuffer",
  "FoldColumn",
  "Folded",
  "LineNr",
  "CursorLineNr",
  "WinSeparator",
  "StatusLine",
  "StatusLineNC",
  "TabLine",
  "TabLineFill",
  "TabLineSel",
  "MsgArea",
  "NotifyBackground",
  "WhichKeyNormal",
  "WhichKeyBorder",
  "SnacksNormal",
  "SnacksNormalNC",
  "SnacksWinBar",
  "SnacksPicker",
  "SnacksPickerList",
  "SnacksPickerPreview",
  "SnacksPickerInput",
}

local function clear_background(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if not ok or type(hl) ~= "table" then
    return
  end
  hl.bg = nil
  hl.ctermbg = nil
  vim.api.nvim_set_hl(0, name, hl)
end

local function apply_transparency()
  for _, group in ipairs(transparent_groups) do
    clear_background(group)
  end
  -- 0.85 opacity on floating windows and the popup menu.
  vim.opt.winblend = 15
  vim.opt.pumblend = 15
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("transparent_background", { clear = true }),
  callback = apply_transparency,
})
apply_transparency()
-- autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
