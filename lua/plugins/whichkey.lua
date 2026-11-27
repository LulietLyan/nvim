-- Show the next available command after a prefix is pressed.
return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 500
    end,
    opts = {
      preset = "modern",
      delay = 200,
      notify = true,
      plugins = {
        marks = true,
        registers = true,
        spelling = { enabled = true, suggestions = 20 },
        presets = {
          operators = true,
          motions = true,
          text_objects = true,
          windows = true,
          nav = true,
          z = true,
          g = true,
        },
      },
      icons = {
        breadcrumb = "»",
        separator = "➜",
        group = "+",
      },
      win = {
        border = "rounded",
        padding = { 1, 2 },
        title = true,
        title_pos = "center",
      },
      layout = {
        width = { min = 20, max = 50 },
        spacing = 3,
        align = "left",
      },
      keys = {
        scroll_down = "<c-d>",
        scroll_up = "<c-u>",
      },
      spec = {
        { "<leader>", group = "主菜单" },
        { "<leader>f", group = "查找" },
        { "<leader>x", group = "诊断" },
        { "<leader>c", group = "代码" },
        { "<leader>s", group = "搜索与环绕" },
        { "<leader>o", group = "打开与文件" },
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.add({
        { "<leader>wk", "<cmd>WhichKey<cr>", desc = "显示所有快捷键" },
        { "<leader>wK", "<cmd>WhichKey <leader><cr>", desc = "显示主菜单快捷键" },
      })
    end,
  },
}
