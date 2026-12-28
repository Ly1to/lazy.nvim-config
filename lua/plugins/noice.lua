return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  dependencies = { 'MunifTanjim/nui.nvim' },
  opts = {
    cmdline = {
      enabled = false, -- temporary disabled
      view = 'cmdline_popup', -- floating popup instead of bottom bar
    },
    messages = { enabled = false }, -- let snacks.notifier handle messages
    notify = { enabled = false },
    lsp = {
      progress = {
        enabled = false,
      },
    },
  },
}
