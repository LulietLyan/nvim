return {
  "mfussenegger/nvim-lint",
  opts = function(_, opts)
    local configured_linters = {
      javascript = { "eslint_d" },
      typescript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescriptreact = { "eslint_d" },
      python = { "pylint", "flake8" },
      lua = { "luacheck" },
      go = { "golangcilint" },
      rust = { "cargo" },
      c = { "cppcheck" },
      cpp = { "cppcheck" },
      java = { "checkstyle" },
      json = { "jsonlint" },
      yaml = { "yamllint" },
      markdown = { "markdownlint" },
      html = { "htmlhint" },
      css = { "stylelint" },
      scss = { "stylelint" },
      less = { "stylelint" },
      vue = { "eslint_d" },
      sh = { "shellcheck" },
      bash = { "shellcheck" },
      zsh = { "shellcheck" },
      fish = { "fish" },
      sql = { "sqlfluff" },
      dockerfile = { "hadolint" },
      -- LaTeX 检查
      tex = { "chktex" },
      -- 其他文件类型
      ["*"] = { "codespell" },
    }

    for ft, names in pairs(configured_linters) do
      local available = vim.tbl_filter(function(name)
        return vim.fn.executable(name) == 1
      end, names)
      opts.linters_by_ft[ft] = vim.list_extend(opts.linters_by_ft[ft] or {}, available)
      opts.linters_by_ft[ft] = LazyVim.dedup(opts.linters_by_ft[ft])
    end
  end,
}
