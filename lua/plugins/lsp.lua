return {
  "neovim/nvim-lspconfig",
  -- event = "VeryLazy",

  -- opts = {
  --   servers = {
  --     clangd = {
  --       mason = false,
  --       cmd = { "clangd", "--background-index", "--clang-tidy" },
  --     },
  --
  --   },
  -- },

  config = function()

    vim.lsp.config["clangd"] = {
      mason = false,
      cmd = { "clangd", "--background-index", "--clang-tidy" },
    }
    vim.lsp.enable("clangd")

    vim.lsp.config["lua_ls"] = {
      cmd = {"lua-language-server"},
      filetypes = {"lua"},
    }
    vim.lsp.enable("lua_ls")

  end,
}
