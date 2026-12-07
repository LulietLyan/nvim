return {
  "nvimdev/dashboard-nvim",
  opts = function(_, opts)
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
    opts.config.header = vim.list_extend({ "", "", "" }, rows)
    table.insert(opts.config.header, "")
  end,
}
