local opt = vim.opt

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    lazyrepo,
    lazypath,
  })
end
opt.rtp:prepend(lazypath)

require('configs.keymap')
require('configs.style')
require('configs.autocommand')

-- Setup lazy.nvim
require('lazy').setup({
  spec = {
    {
      'shaunsingh/nord.nvim',
      init = function()
        vim.g.nord_contrast = true
        vim.g.nord_borders = false
        vim.g.nord_disable_background = true
        vim.g.nord_italic = true
        vim.g.nord_uniform_diff_background = true
        vim.g.nord_bold = false
      end,
    },

    { 'mason-org/mason.nvim', opts = {} },

    { import = 'plugins' },
  },

  rocks = { enabled = false },
  install = {},
  checker = { enabled = true, notify = false },
  change_detection = { enabled = true, notify = false },
})

vim.cmd.colorscheme('nord')
