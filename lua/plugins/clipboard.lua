-- Sync yanks to the system clipboard of the *local* terminal machine.
--
-- On this Linux host reached over SSH from Windows or macOS, the remote host
-- cannot access the local OS clipboard directly. OSC 52 sends the yanked text
-- through the terminal, which writes it to the local clipboard (Windows
-- Terminal, iTerm2, WezTerm, Kitty, ...). LazyVim clears 'clipboard' on SSH so
-- the native OS provider is not used; on local sessions 'unnamedplus' handles
-- the system clipboard as usual.
return {
  "ojroques/nvim-osc52",
  event = "VeryLazy",
  opts = { silent = true, tmux_passthrough = true },
  config = function(_, opts)
    local osc52 = require("osc52")
    osc52.setup(opts)

    if #vim.api.nvim_list_uis() == 0 or not (vim.env.SSH_CONNECTION or vim.env.SSH_TTY) then
      return
    end

    vim.api.nvim_create_autocmd("TextYankPost", {
      group = vim.api.nvim_create_augroup("ssh_clipboard", { clear = true }),
      callback = function()
        local event = vim.v.event
        if event.operator ~= "y" then
          return
        end
        -- Forward y, "+y and "*y; leave other named registers private.
        local reg = event.regname
        if reg ~= "" and reg ~= "+" and reg ~= "*" then
          return
        end
        local text = table.concat(event.regcontents, "\n")
        if event.regtype == "V" then
          text = text .. "\n"
        end
        osc52.copy(text)
      end,
    })
  end,
}
