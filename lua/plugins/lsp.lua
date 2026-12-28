return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = true,
        exclude = { "vue" },
      },
      codelens = {
        enabled = false,
      },
      setup = {
        gopls = function(_, opts)
          -- Use the gopls available on PATH instead of Mason's package, whose
          -- latest release may require a newer Go toolchain than the host has.
          -- gopls provides gd (definition) and gI (implementation) for Go.
          vim.lsp.config("gopls", opts)
          vim.lsp.enable("gopls")
          return true
        end,
      },
      servers = {
        gopls = {},
        lua_ls = {
          settings = {
            Lua = {
              workspace = {
                checkThirdParty = false,
              },
              codeLens = {
                enable = true,
              },
              completion = {
                callSnippet = "Replace",
              },
              doc = {
                privateName = { "^_" },
              },
              hint = {
                enable = true,
                setType = false,
                paramType = true,
                paramName = "Disable",
                semicolon = "Disable",
                arrayIndex = "Disable",
              },
            },
          },
        },
        pyright = {},
      },
    },
  },
}
