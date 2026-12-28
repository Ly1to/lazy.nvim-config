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
map('v', 'v', vblock, { desc = 'Toggle blockwise visual mode' })

map('n', '<Esc>', '<cmd>noh<CR>', { desc = 'Clear search highlight' })

map(
  'n',
  '<leader>d',
  vim.diagnostic.open_float,
  { desc = 'Open diagnostic float' }
)
map('n', '[d', vim.diagnostic.goto_prev, { desc = 'Previous diagnostic' })
map('n', ']d', vim.diagnostic.goto_next, { desc = 'Next diagnostic' })

map({ 'n', 'v' }, '<leader>;', 'q:', { desc = 'Open command history window' })
vim.api.nvim_create_autocmd('CmdwinEnter', {
  callback = function()
    map(
      'n',
      '<Esc>',
      '<cmd>quit<CR>',
      { buffer = true, silent = true, desc = 'Close command window' }
    )
  end,
})

map('n', '<leader>q', '<cmd>qa<cr>', { desc = 'Quit all' })
