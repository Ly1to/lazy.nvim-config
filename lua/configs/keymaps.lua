local map = vim.keymap.set

map("v", "v", function()
  local m = vim.fn.mode()
  if m == "\22" or m == "\19" then
    return
  end
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-v>", true, false, true), "n", false)
end, { desc = "Visual Block Mode" })
