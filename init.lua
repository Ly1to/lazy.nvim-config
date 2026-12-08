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

-- simple options
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2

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
      config = function()
        vim.cmd.colorscheme("nord")
      end,

      -- "rebelot/kanagawa.nvim",
      -- lazy = false,
      -- priority = 1000,
      --
      -- opts = {},
      --
      -- config = function()
      --   vim.cmd.colorscheme("kanagawa")
      -- end,

      -- "folke/tokyonight.nvim",
      --
      -- opts = {
      --   transparent = true,
      --   styles = {
      --     sidebars = "transparent",
      --     floats = "transparent",
      --   },
      -- },
      --
      -- config = function()
      --   vim.cmd.colorscheme("tokyonight")
      -- end,

    },

    {
      "mason-org/mason.nvim",
      opts = {},
    },

    { import = "plugins" },
    -- { import = "configs" },

  },

  rocks = {
	  enabled = false,
  },
  install = {},
  checker = { enabled = true },
})
