-- The nvim-cmp extra supplies the active completion engine. Keep the stock
-- LazyVim engine installed so switching back only requires toggling the extra.
if not LazyVim.has_extra("coding.nvim-cmp") then
  return {}
end

return {
  "saghen/blink.cmp",
  version = "1.*",
  enabled = true,
  lazy = true,
  module = false,
}
