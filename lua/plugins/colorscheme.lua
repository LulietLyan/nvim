return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    init = function()
      -- Contrast must be set before the colorscheme loads.
      vim.g.everforest_background = "medium"
      vim.g.everforest_transparent_background = 1
    end,
  },
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "dark",
      transparent = true,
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
}
