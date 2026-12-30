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
      signature = {
        auto_open = { enabled = false }, -- don't auto-show signature help (and its documentation)
      },
    },
    views = {
      hover = {
        border = {
          style = 'rounded',
          padding = { 0, 2 },
        },
        win_options = {
          winhighlight = {
            Normal = 'BlinkCmpMenu',
            FloatBorder = 'BlinkCmpMenuBorder',
          },
        },
      },
    },
  },
}
