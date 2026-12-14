local opt = vim.opt

vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function ()
    vim.highlight.on_yank({
      higroup = "IncSearch",
      timeout = 300,
    })
  end
})

opt.scrolloff = 3
opt.sidescrolloff = 3

opt.number = true
opt.relativenumber = true

opt.clipboard = "unnamedplus"

opt.expandtab = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.numberwidth = 4
opt.ttimeoutlen = 10

opt.cmdheight = 0
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.splitright = true
opt.splitbelow = true

opt.swapfile = false
opt.autoread = true
vim.bo.autoread = true

opt.cursorline = true
opt.cursorlineopt = "number"
opt.termguicolors = true

vim.g.snacks_animate = false
