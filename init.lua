-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.snacks_animate = false

-- simple options
local opt = vim.opt
opt.clipboard = "unnamedplus"

opt.number = true
opt.relativenumber = true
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

require("configs.keymaps")

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    {
      "shaunsingh/nord.nvim",
      lazy = false,
      priority = 1000,
      init = function ()
        vim.g.nord_contrast = true
        vim.g.nord_borders = false
        vim.g.nord_disable_background = true
        vim.g.nord_italic = true
        vim.g.nord_uniform_diff_background = true
        vim.g.nord_bold = false
      end,

      config = function()
        vim.cmd.colorscheme("nord")
      end,
    },

    {
      "mason-org/mason.nvim",
      opts = {},
    },

    { import = "plugins" },

  },

  rocks = {
	  enabled = false,
  },
  install = {},
  checker = { enabled = true },
})
