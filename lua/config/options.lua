vim.opt.mouse = "a"
vim.opt.mousemodel = "extend"
-- 15% blend keeps floating windows and popup menus at 0.85 opacity.
vim.opt.winblend = 15
vim.opt.pumblend = 15
if vim.g.neovide then
  vim.g.neovide_opacity = 0.85
  vim.g.neovide_normal_opacity = 0.85
end
