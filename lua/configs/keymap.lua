vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local map = vim.keymap.set

local vblock = function()
  local m = vim.fn.mode()
  if m == '\22' or m == '\19' then
    return
  end
  local targetKey = vim.api.nvim_replace_termcodes('<C-v>', true, false, true)
  vim.api.nvim_feedkeys(targetKey, 'n', false)
end
map('v', 'v', vblock)

map('n', '<Esc>', '<cmd>noh<CR>')

map('n', '<leader>d', vim.diagnostic.open_float)
map('n', '[d', vim.diagnostic.goto_prev)
map('n', 'd]', vim.diagnostic.goto_next)

map({ 'n', 'v' }, '<leader>;', 'q:')
vim.api.nvim_create_autocmd('CmdwinEnter', {
  callback = function()
    map('n', '<Esc>', '<cmd>quit<CR>', { buffer = true, silent = true })
  end,
})

map('n', '<leader>q', '<cmd>qa<cr>')
