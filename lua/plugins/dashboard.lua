return {
  "nvimdev/dashboard-nvim",
  init = function()
    local ns = vim.api.nvim_create_namespace("dashboard_spacing")
    vim.api.nvim_create_autocmd("User", {
      pattern = "DashboardLoaded",
      group = vim.api.nvim_create_augroup("dashboard_spacing", { clear = true }),
      callback = function()
        if vim.bo.filetype ~= "dashboard" then
          return
        end
        local buf = vim.api.nvim_get_current_buf()
        local height = vim.api.nvim_win_get_height(0)
        vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        local content = #lines
        if content > height then
          -- Collapse the menu's spacer rows on short terminals.
          vim.wo.conceallevel = 2
          for i, line in ipairs(lines) do
            if line:match("^%s*$") then
              vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, { conceal_lines = "" })
              content = content - 1
            end
          end
        end
        local padding = math.max(0, math.floor((height - content) / 2))
        if padding > 0 then
          local space = {}
          for _ = 1, padding do
            space[#space + 1] = { { "" } }
          end
          vim.api.nvim_buf_set_extmark(buf, ns, 0, 0, { virt_lines = space, virt_lines_above = true })
        end
        vim.fn.winrestview({ topline = 1, topfill = padding })
      end,
    })
  end,
  opts = function(_, opts)
    -- The Chezmoi extra replaces this action. Keep Config aligned with <leader>fc.
    for _, item in ipairs(opts.config.center) do
      if item.key == "c" then
        item.action = "lua LazyVim.pick.config_files()()"
        break
      end
    end

    -- ANSI Shadow, the FIGlet font used in the upstream header.
    local logo = [[
██╗   ██╗███████╗ ██████╗ ██████╗ ██████╗ ███████╗
██║   ██║██╔════╝██╔════╝██╔═══██╗██╔══██╗██╔════╝
██║   ██║███████╗██║     ██║   ██║██║  ██║█████╗
╚██╗ ██╔╝╚════██║██║     ██║   ██║██║  ██║██╔══╝
 ╚████╔╝ ███████║╚██████╗╚██████╔╝██████╔╝███████╗
  ╚═══╝  ╚══════╝ ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝
]]
    local rows = vim.split(vim.trim(logo), "\n")
    local width = vim.fn.strdisplaywidth(rows[1])
    for i, row in ipairs(rows) do
      rows[i] = row .. string.rep(" ", width - vim.fn.strdisplaywidth(row))
    end
    opts.config.header = rows
    table.insert(opts.config.header, "")
  end,
}
