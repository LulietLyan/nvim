return {
  "Pocco81/auto-save.nvim",
  event = "InsertEnter",
  cmd = "ASToggle",
  opts = {
    condition = function(buf)
      return vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buftype == ""
        and vim.bo[buf].modifiable
        and not vim.bo[buf].readonly
        and vim.api.nvim_buf_get_name(buf) ~= ""
    end,
  },
}
