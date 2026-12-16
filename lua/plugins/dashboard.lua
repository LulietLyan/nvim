local function center(win, buf, ns)
  if not vim.api.nvim_win_is_valid(win) or vim.api.nvim_win_get_buf(win) ~= buf then
    return
  end

  local height = vim.api.nvim_win_get_height(win)
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  local content = #lines
  if content > height then
    -- Collapse the menu's spacer rows on short terminals.
    vim.wo[win].conceallevel = 2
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
  vim.api.nvim_win_call(win, function()
    vim.fn.winrestview({ topline = 1, topfill = padding })
  end)
end

return {
  "nvimdev/dashboard-nvim",
  config = function(_, opts)
    local dashboard = require("dashboard")
    -- Dashboard clears its instance state when the buffer closes.
    local methods = getmetatable(dashboard).__index
    local load_theme = methods.load_theme
    local ns = vim.api.nvim_create_namespace("dashboard_spacing")
    local group = vim.api.nvim_create_augroup("dashboard_spacing", { clear = true })

    function methods:load_theme(theme_opts)
      load_theme(self, theme_opts)
      local win, buf = self.winid, self.bufnr
      -- DashboardLoaded runs after the first draw. Center after the synchronous render.
      center(win, buf, ns)
      -- Register after the theme's own resize handler so it can rebuild the menu first.
      vim.api.nvim_create_autocmd("VimResized", {
        buffer = buf,
        group = group,
        callback = function()
          center(win, buf, ns)
        end,
      })
    end

    dashboard.setup(opts)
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
