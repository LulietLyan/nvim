return {
  "windwp/nvim-autopairs",
  ft = { "tex", "plaintex" },
  config = function()
    local pairs = require("nvim-autopairs")
    pairs.setup({ map_cr = false, map_bs = false })
    pairs.clear_rules()
    pairs.add_rule(require("nvim-autopairs.rule")("$", "$", { "tex", "plaintex" }))
  end,
}
