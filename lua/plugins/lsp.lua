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

  end,
}
