-- Clipboard integration for local editors and remote terminal sessions.
-- Local copy/paste uses the OS provider. When Neovim runs over SSH without a
-- provider, OSC 52 sends yanks to the terminal clipboard. Paste from another
-- app remains the terminal's native paste input, which works on desktop and iOS.
return {
  {
    "ojroques/nvim-osc52",
    event = "VeryLazy",
    config = function()
      local osc52 = require("osc52")
      osc52.setup({
        max_length = 0,
        silent = true,
        trim = false,
        tmux_passthrough = true,
      })

      local function has_system_clipboard()
        local pairs = {
          { "wl-copy", "wl-paste" },
          { "xclip", "xclip" },
          { "xsel", "xsel" },
          { "pbcopy", "pbpaste" },
          { "win32yank.exe", "win32yank.exe" },
          { "powershell.exe", "powershell.exe" },
          { "pwsh", "pwsh" },
          { "termux-clipboard-set", "termux-clipboard-get" },
        }
        for _, pair in ipairs(pairs) do
          if vim.fn.executable(pair[1]) == 1 and vim.fn.executable(pair[2]) == 1 then
            return true
          end
        end
        return false
      end

      if not has_system_clipboard() then
        local function copy(lines)
          osc52.copy(table.concat(lines, "\n"))
        end

        local function paste()
          local value = vim.fn.getreg("+")
          if value == "" then
            value = vim.fn.getreg("*")
          end
          return { vim.fn.split(value, "\n", true), vim.fn.getregtype("+") }
        end

        vim.g.clipboard = {
          name = "OSC 52",
          copy = { ["+"] = copy, ["*"] = copy },
          paste = { ["+"] = paste, ["*"] = paste },
        }
      end

      vim.api.nvim_create_autocmd("TextYankPost", {
        group = vim.api.nvim_create_augroup("osc52_clipboard", { clear = true }),
        callback = function()
          if vim.v.event.operator == "y" then
            osc52.copy_register(vim.v.event.regname ~= "" and vim.v.event.regname or '"')
          end
        end,
      })
    end,
  },
}
