local winhighlight = table.concat({
  'Normal:BlinkCmpMenu',
  'FloatBorder:BlinkCmpMenuBorder',
  'EndOfBuffer:BlinkCmpMenu',
  'CursorLine:BlinkCmpMenuSelection',
  'Search:None',
  'CurSearch:None',
}, ',')

local winhighlight = table.concat({
  'Normal:BlinkCmpMenu',
  'FloatBorder:BlinkCmpMenuBorder',
  'EndOfBuffer:BlinkCmpMenu',
  'CursorLine:BlinkCmpMenuSelection',
  'Search:None',
  'CurSearch:None',
}, ',')

local function setup_highlights()
  local transparent = { bg = 'NONE' }
  local float = vim.tbl_extend('force', { fg = '#D8DEE9' }, transparent)
  local border = vim.tbl_extend('force', { fg = '#E5E9F0' }, transparent)
  local muted = vim.tbl_extend('force', { fg = '#D8DEE9' }, transparent)
  local selection = { fg = '#ECEFF4', bg = '#4C566A' }

  vim.api.nvim_set_hl(0, 'BlinkCmpMenu', float)
  vim.api.nvim_set_hl(0, 'BlinkCmpDoc', float)
  vim.api.nvim_set_hl(0, 'BlinkCmpSignatureHelp', float)
  vim.api.nvim_set_hl(0, 'BlinkCmpMenuBorder', border)
  vim.api.nvim_set_hl(0, 'BlinkCmpDocBorder', border)
  vim.api.nvim_set_hl(0, 'BlinkCmpSignatureHelpBorder', border)
  vim.api.nvim_set_hl(0, 'BlinkCmpMenuSelection', selection)
  vim.api.nvim_set_hl(0, 'BlinkCmpDocSeparator', muted)
  vim.api.nvim_set_hl(0, 'BlinkCmpLabel', float)
  vim.api.nvim_set_hl(0, 'BlinkCmpLabelDetail', muted)
  vim.api.nvim_set_hl(0, 'BlinkCmpLabelDescription', muted)
  vim.api.nvim_set_hl(0, 'BlinkCmpLabelDeprecated', muted)
  vim.api.nvim_set_hl(0, 'BlinkCmpSource', muted)
  vim.api.nvim_set_hl(0, 'BlinkCmpKind', muted)
end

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
    signature = {
      enabled = false,
      window = {
        border = 'rounded',
        scrollbar = false,
        winhighlight = winhighlight,
      },
    },
    completion = {
      -- begin
      menu = {
        auto_show = true,
        scrollbar = false,
        border = 'rounded',
        winhighlight = winhighlight,

        draw = {
          padding = { 0, 1 },
          columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } },
        },
      },

      documentation = {
        auto_show = false,
        window = {
          border = 'rounded',
          scrollbar = false,
          winhighlight = winhighlight,
        },
      },
      ghost_text = { enabled = true },
      -- end
    },

    sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
    fuzzy = { implementation = 'rust' },
  },
  config = function(_, opts)
    require('blink.cmp').setup(opts)
    setup_highlights()
    vim.api.nvim_create_autocmd('ColorScheme', {
      group = vim.api.nvim_create_augroup(
        'DotfBlinkCmpHighlights',
        { clear = true }
      ),
      callback = setup_highlights,
    })
  end,
}
