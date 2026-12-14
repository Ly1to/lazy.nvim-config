vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local map = vim.keymap.set

-- press vv to v-block
map('v', 'v', function()
  local m = vim.fn.mode()
  if m == '\22' or m == '\19' then
    return
  end
  local targetKey = vim.api.nvim_replace_termcodes('<C-v>', true, false, true)
  vim.api.nvim_feedkeys(targetKey, 'n', false)
end)

-- noh the pattern highlight
map('n', '<Esc>', '<cmd>noh<CR>')

-- lsp diagnostic keymap
map('n', '<leader>d', vim.diagnostic.open_float)
map('n', '[d', vim.diagnostic.goto_prev)
map('n', 'd]', vim.diagnostic.goto_next)

-- command-line window
map({ 'n', 'v' }, '<leader>;', 'q:')
vim.api.nvim_create_autocmd('CmdwinEnter', {
  callback = function()
    map('n', '<Esc>', '<cmd>quit<CR>', { buffer = true, silent = true })
  end,
})

map('n', '<leader>q', '<cmd>q<cr>')
