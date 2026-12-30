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
      picker_highlights()
      vim.api.nvim_create_autocmd('ColorScheme', {
        group = vim.api.nvim_create_augroup('DotfSnacksPickerHl', {
          clear = true,
        }),
        callback = picker_highlights,
      })
    end,

    keys = {
      {
        '<leader><space>',
        function()
          Snacks.picker.files({
            on_show = function()
              vim.cmd.stopinsert()
            end,
          })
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
      -- { "<leader>;", function() Snacks.picker.command_history({focus = "list"}) end, desc = "Command History" },
      {
        '<leader>n',
        function()
          Snacks.picker.notifications({
            on_show = function()
              vim.cmd.stopinsert()
            end,
          })
        end,
        desc = 'Notifications',
      },
      -- {
      --   '<leader>e',
      --   function()
      --     Snacks.terminal()
      --   end,
      --   mode = 'n',
      -- },
      -- { "<c-cr>", function() Snacks.terminal() end, desc = "Toggle Terminal", mode = { "n", "t" } },
    },
  },
}
