local terminal_winhl = table.concat({
  'Normal:BlinkCmpMenu',
  'NormalNC:BlinkCmpMenu',
  'FloatBorder:BlinkCmpMenuBorder',
  'FloatTitle:BlinkCmpMenuBorder',
  'FloatFooter:BlinkCmpMenuBorder',
  'EndOfBuffer:BlinkCmpMenu',
}, ',')

-- Inner padding: an outer rounded float wraps an inner borderless terminal
local PAD_X = 2
local PAD_Y = 1

local function terminal_dims()
  local cols, lines = vim.o.columns, vim.o.lines
  local ow = math.max(2 * PAD_X + 1, math.floor(cols * 0.8))
  local oh = math.max(2 * PAD_Y + 1, math.floor(lines * 0.8))
  local row = math.max(0, math.floor((lines - (oh + 2)) / 2))
  local col = math.max(0, math.floor((cols - (ow + 2)) / 2))
  return ow, oh, row, col
end

local function layout_terminal(t)
  local ow, oh, row, col = terminal_dims()
  local outer = t._padding_win
  vim.api.nvim_win_set_config(outer, {
    relative = 'editor',
    row = row,
    col = col,
    width = ow,
    height = oh,
  })
  vim.api.nvim_win_set_config(t.win, {
    relative = 'win',
    win = outer,
    row = PAD_Y,
    col = PAD_X,
    width = ow - 2 * PAD_X,
    height = oh - 2 * PAD_Y,
    border = 'none',
    zindex = 51,
  })
  vim.wo[t.win].winhighlight = terminal_winhl
end

local function open_terminal_padding(t)
  if t._padding_win and vim.api.nvim_win_is_valid(t._padding_win) then
    pcall(vim.api.nvim_win_close, t._padding_win, true)
  end
  local ow, oh, row, col = terminal_dims()
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].swapfile = false
  local outer = vim.api.nvim_open_win(buf, false, {
    relative = 'editor',
    row = row,
    col = col,
    width = ow,
    height = oh,
    style = 'minimal',
    border = 'rounded',
    focusable = false,
    zindex = 50,
  })
  vim.wo[outer].winhighlight = terminal_winhl
  vim.wo[outer].winblend = 0
  t._padding_win = outer
  layout_terminal(t)
end

local function close_terminal_padding(t)
  if t._padding_win and vim.api.nvim_win_is_valid(t._padding_win) then
    pcall(vim.api.nvim_win_close, t._padding_win, true)
  end
  t._padding_win = nil
end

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
          border = 'none',
          backdrop = false,
          width = 0.8,
          height = 0.8,
          resize = false,
          wo = {
            winhighlight = terminal_winhl,
          },
          on_win = open_terminal_padding,
          on_close = close_terminal_padding,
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

      vim.api.nvim_create_autocmd('VimResized', {
        group = vim.api.nvim_create_augroup('DotfSnacksTerminalLayout', {
          clear = true,
        }),
        callback = function()
          for _, t in ipairs(Snacks.terminal.list()) do
            if
              t._padding_win
              and vim.api.nvim_win_is_valid(t._padding_win)
              and t.win
              and vim.api.nvim_win_is_valid(t.win)
            then
              layout_terminal(t)
            end
          end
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
