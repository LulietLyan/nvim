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
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "dark",
    },
  },
  {
    "julien/vim-colors-green",
    lazy = false,
    priority = 1000,
  },
  {
    "necrogoru/shades-of-purple.nvim",
    lazy = false,
    priority = 1000,
    -- Avoid setup() here: it applies this colorscheme immediately.
    config = function() end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "green",
    },
  },
}
