local terminal_winhl = table.concat({
  'Normal:BlinkCmpMenu',
  'NormalNC:BlinkCmpMenu',
  'FloatBorder:BlinkCmpMenuBorder',
  'FloatTitle:BlinkCmpMenuBorder',
  'FloatFooter:BlinkCmpMenuBorder',
  'EndOfBuffer:BlinkCmpMenu',
}, ',')

return {
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    dependencies = {
      { 'nvim-mini/mini.icons', version = false, opts = {} },
    },

    ---@type snacks.Config
    opts = {
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      input = { enabled = true },
      picker = {
        enabled = true,
        layout = {
          layout = { backdrop = false },
        },
        win = {
          input = {
            keys = {
              ['o'] = { 'confirm', mode = 'n' },
              ['<Esc>'] = { 'focus_list', mode = 'i' },
            },
          },
          list = {
            keys = {
              ['o'] = { 'confirm', mode = 'n' },
            },
          },
        },
      },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      terminal = {
        enabled = true,
        win = {
          style = 'float',
          position = 'float',
          border = 'rounded',
          backdrop = false,
          width = 0.8,
          height = 0.8,
          wo = {
            winhighlight = terminal_winhl,
          },
        },
      },
      words = { enabled = true },
    },

    config = function(_, opts)
      require('snacks').setup(opts)

      -- Match blink.cmp: transparent background + rounded border
      local function picker_highlights()
        vim.api.nvim_set_hl(0, 'SnacksPicker', { link = 'BlinkCmpMenu' })
        vim.api.nvim_set_hl(0, 'SnacksPickerBorder', {
          link = 'BlinkCmpMenuBorder',
        })
        vim.api.nvim_set_hl(0, 'SnacksPickerTitle', {
          link = 'BlinkCmpMenuBorder',
        })
        vim.api.nvim_set_hl(0, 'SnacksPickerFooter', {
          link = 'BlinkCmpMenuBorder',
        })
        vim.api.nvim_set_hl(0, 'SnacksPickerListCursorLine', {
          link = 'BlinkCmpMenuSelection',
        })
      end
      -- nord's TermOpen autocmd overrides winhighlight on first terminal open;
      -- re-register ours after the colorscheme loads so it runs last.
      local function terminal_termopen()
        vim.api.nvim_create_autocmd('TermOpen', {
          group = vim.api.nvim_create_augroup('DotfSnacksTerminal', {
            clear = true,
          }),
          pattern = '*',
          callback = function(args)
            if vim.b[args.buf].snacks_terminal then
              for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
                vim.wo[win].winhighlight = terminal_winhl
              end
            end
          end,
        })
      end

      picker_highlights()
      terminal_termopen()
      vim.api.nvim_create_autocmd('ColorScheme', {
        group = vim.api.nvim_create_augroup('DotfSnacksPickerHl', {
          clear = true,
        }),
        callback = function()
          picker_highlights()
          terminal_termopen()
        end,
      })
    end,

    keys = {
      {
        '<leader><space>',
        function()
          Snacks.picker.files({ focus = 'list' })
        end,
        desc = 'Find files',
      },
      {
        '<leader>,',
        function()
          Snacks.picker.buffers({ focus = 'list' })
        end,
        desc = 'Buffers',
      },
      {
        '<leader>/',
        function()
          Snacks.picker.grep({
            win = {
              input = {
                keys = {
                  ['<Esc>'] = { 'close', mode = { 'n', 'i' } },
                },
              },
            },
          })
        end,
        desc = 'Grep',
      },
      {
        '<leader>n',
        function()
          Snacks.picker.notifications({ focus = 'list' })
        end,
        desc = 'Notifications',
      },
      {
        '<c-cr>',
        function()
          Snacks.terminal()
        end,
        desc = 'Toggle Terminal',
        mode = { 'n', 't' },
      },
    },
  },
}
