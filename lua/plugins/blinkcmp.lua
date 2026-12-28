return {
  'saghen/blink.cmp',
  dependencies = {
    'saghen/blink.lib',
    -- optional: provides snippets for the snippet source
    'rafamadriz/friendly-snippets',
  },

  build = function()
    require('blink.cmp').build():pwait()
  end,

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = { preset = 'default' },
    signature = { enabled = false },
    completion = {
      -- begin
      menu = {
        auto_show = true,
        scrollbar = false,
        border = 'rounded',

        draw = {
          padding = { 0, 1 },
          components = {
            kind_icon = {
              text = function(ctx)
                return ' ' .. ctx.kind_icon .. ctx.icon_gap .. ' '
              end,
            },
          },
          columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } },
        },
      },

      documentation = { auto_show = false },
      ghost_text = { enabled = true },
      -- end
    },

    sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
    fuzzy = { implementation = 'rust' },
  },
}
