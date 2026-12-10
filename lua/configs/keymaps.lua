local map = vim.keymap.set

-- press v in visualmode to v-block
map("v", "v", function()
  local m = vim.fn.mode()
  if m == "\22" or m == "\19" then
    return
  end
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-v>", true, false, true), "n", false)
end, { desc = "visual block mode" })

-- noh the pattern highlight before
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "clear search highlight" })

-- diagnostic keymap
map("n", "<leader>d", vim.diagnostic.open_float, {desc = "show line diagnostics"})
map("n", "[d", vim.diagnostic.goto_prev, {desc = "previous diagnostic"})
map("n", "d]", vim.diagnostic.goto_next, {desc = "next diagnostic"})

-- open and command-line window
map({"n", "v"}, "<leader>;", "q:", {desc = "enter command-line window"})
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function ()
    map("n", "<Esc>", "<cmd>quit<CR>", {buffer = true, silent = true, desc = "close command-line window"})
  end
})
