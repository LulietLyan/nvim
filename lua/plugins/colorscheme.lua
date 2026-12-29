return {
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    init = function()
      -- Contrast must be set before the colorscheme loads.
      vim.g.everforest_background = "medium"
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}
