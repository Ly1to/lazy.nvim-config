local map = vim.keymap.set

-- press v in visualmode to v-block
map("v", "v", function()
  local m = vim.fn.mode()
  if m == "\22" or m == "\19" then
    return
  end
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-v>", true, false, true), "n", false)
end, { desc = "Visual Block Mode" })

-- noh the pattern highlight before
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear search highlight" })
