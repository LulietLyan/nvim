return {
  "numToStr/Comment.nvim",
  event = "LazyFile",
  dependencies = {
    { "JoosepAlviste/nvim-ts-context-commentstring", opts = { enable_autocmd = false } },
  },
  opts = function()
    return {
      mappings = { basic = false, extra = false },
      pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
    }
  end,
}
