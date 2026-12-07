return {
  "kylechui/nvim-surround",
  version = "^4.0.0",
  event = "LazyFile",
  init = function()
    -- Keep Visual S available to LazyVim (Flash Treesitter).
    vim.g.nvim_surround_no_visual_mappings = true
  end,
  opts = {},
}
