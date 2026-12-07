return {
  "ojroques/nvim-osc52",
  event = "VeryLazy",
  opts = { silent = true, tmux_passthrough = true },
  config = function(_, opts)
    local osc52 = require("osc52")
    osc52.setup(opts)
    if vim.env.SSH_TTY and #vim.api.nvim_list_uis() > 0 then
      vim.api.nvim_create_autocmd("TextYankPost", {
        group = vim.api.nvim_create_augroup("ssh_clipboard", { clear = true }),
        callback = function()
          local event = vim.v.event
          if event.operator == "y" and event.regname == "" then
            osc52.copy(table.concat(event.regcontents, "\n") .. (event.regtype == "V" and "\n" or ""))
          end
        end,
      })
    end
  end,
}
