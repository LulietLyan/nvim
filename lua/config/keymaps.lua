-- Keep custom mappings small and predictable.
-- Clipboard actions are intentionally left to Vim's native y/p commands and
-- the terminal's own copy/paste gestures. This avoids hijacking Ctrl/Meta
-- combinations on desktop, mobile, and remote terminals.

local map = vim.keymap.set

local terminal_buf
local terminal_win

local function toggle_terminal()
  if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
    vim.api.nvim_win_close(terminal_win, true)
    terminal_win = nil
    return
  end

  vim.cmd("botright 12split")
  terminal_win = vim.api.nvim_get_current_win()

  if terminal_buf and vim.api.nvim_buf_is_valid(terminal_buf) then
    vim.api.nvim_win_set_buf(terminal_win, terminal_buf)
  else
    vim.cmd("terminal")
    terminal_buf = vim.api.nvim_get_current_buf()
    vim.bo[terminal_buf].buflisted = false
  end

  vim.cmd("startinsert")
end

local function toggle_file_tree()
  if vim.fn.exists(":Neotree") == 2 then
    vim.cmd("Neotree toggle")
    return
  end

  local ok, snacks = pcall(require, "snacks")
  if ok and snacks.explorer then
    snacks.explorer()
  else
    require("telescope.builtin").find_files()
  end
end

-- These mappings use readable leader sequences and avoid terminal-sensitive
-- modifier combinations. LazyVim supplies the rest of the standard mappings.
map("n", "<leader>e", toggle_file_tree, { desc = "文件树" })
map({ "n", "t" }, "<leader>ot", toggle_terminal, { desc = "终端" })
map("n", "<leader>os", "<cmd>w<cr>", { desc = "保存文件" })
map("n", "<leader>oq", "<cmd>bd<cr>", { desc = "关闭当前文件" })
map("n", "<leader>oQ", "<cmd>qa<cr>", { desc = "退出 Neovim" })
map("n", "<leader>on", "<cmd>enew<cr>", { desc = "新建文件" })

-- The terminal uses the standard escape sequence to return to Normal mode.
map("t", "<Esc>", "<C-\\><C-n>", { desc = "退出终端输入" })

-- Remove modifier-heavy editor mappings supplied by optional extras. Native
-- Vim behavior and terminal paste gestures remain available for these keys.
for _, lhs in ipairs({
  "<C-s>",
  "<C-x>",
  "<C-a>",
  "<C-h>",
  "<C-j>",
  "<C-k>",
  "<C-l>",
  "<C-Up>",
  "<C-Down>",
  "<C-Left>",
  "<C-Right>",
  "<A-j>",
  "<A-k>",
}) do
  for _, mode in ipairs({ "n", "i", "v", "x", "o", "t", "c", "s" }) do
    pcall(vim.keymap.del, mode, lhs)
  end
end
