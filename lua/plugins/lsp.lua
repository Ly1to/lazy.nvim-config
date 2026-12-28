return {
  'neovim/nvim-lspconfig',

  config = function()
    vim.lsp.config['clangd'] = {
      cmd = {
        'clangd',
        '--background-index',
        '--clang-tidy',
        '--enable-config',
        '--query-driver=/usr/bin/clang++,/usr/bin/g++',
      },
    }
    vim.lsp.enable('clangd')

    vim.lsp.config['lua_ls'] = {
      cmd = { 'lua-language-server' },
      filetypes = { 'lua' },

      -- settings = {
      --   Lua = {
      --     runtime = { version = 'LuaJIT' },
      --     diagnostics = { globals = { 'love' } },
      --     workspace = {
      --       checkThirdParty = false,
      --       library = { '${3rd}/love2d/library' },
      --     },
      --   },
      -- },

      -- settings = {
      --   Lua = {
      --     runtime = {version = 'LuaJIT'},
      --     diagnostics = {globals = {"vim"}},
      --     workspace = {
      --       library = {
      --         vim.fn.stdpath("config"),
      --         vim.fn.stdpath("data") .. "/lazy",
      --         vim.api.nvim_get_runtime_file("", true),
      --       },
      --       checkThirdParty = false,
      --     },
      --     telemetry = {enabled = false},
      --   },
      -- },
    }
    vim.lsp.enable('lua_ls')

    vim.lsp.config['basedpyright'] = {}
    vim.lsp.enable('basedpyright')

    vim.lsp.config['ts_ls'] = {}
    vim.lsp.enable('ts_ls')

    vim.lsp.config['jdtls'] = {}
    vim.lsp.enable('jdtls')

    vim.lsp.enable('superhtml')
  end,
}
