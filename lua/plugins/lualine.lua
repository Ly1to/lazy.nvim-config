local pending_count = ''

local function set_count(value)
  if pending_count == value then
    return
  end
  pending_count = value
  local ok, lualine = pcall(require, 'lualine')
  if ok then
    pcall(lualine.refresh, { force = true })
  end
  pcall(vim.cmd, 'redrawstatus')
end

vim.on_key(function(key)
  local mode = vim.api.nvim_get_mode().mode
  local first = mode:sub(1, 1):lower()
  if first ~= 'n' and first ~= 'v' and mode ~= '\22' then
    set_count('')
    return
  end
  if key:match('^[1-9]$') or (key == '0' and pending_count ~= '') then
    set_count(pending_count .. key)
  else
    set_count('')
  end
end, vim.api.nvim_create_namespace('dotf_lualine_count'))

local colors = {
  nord1 = '#3B4252',
  nord5 = '#E5E9F0',
  nord7 = '#8FBCBB',
  nord8 = '#88C0D0',
  nord9 = '#81A1C1',
  nord14 = '#A3BE8C',
  nord15 = '#B48EAD',
  nord13 = '#EBCB8B',
}

local theme = {
  normal = {
    a = { fg = colors.nord5, bg = colors.nord1, gui = 'none' },
    b = { fg = colors.nord5, bg = colors.nord1 },
    c = { fg = colors.nord8, bg = colors.nord1, gui = 'none' },
  },
  insert = { c = { fg = colors.nord7, bg = colors.nord1, gui = 'none' } },
  visual = { c = { fg = colors.nord9, bg = colors.nord1, gui = 'none' } },
  replace = { c = { fg = colors.nord15, bg = colors.nord1, gui = 'none' } },
  command = { c = { fg = colors.nord14, bg = colors.nord1, gui = 'none' } },
  terminal = { c = { fg = colors.nord13, bg = colors.nord1, gui = 'none' } },
  inactive = {
    a = { fg = colors.nord5, bg = colors.nord1, gui = 'none' },
    b = { fg = colors.nord5, bg = colors.nord1 },
    c = { fg = colors.nord5, bg = colors.nord1 },
  },
}

return {
  'nvim-lualine/lualine.nvim',
  opts = {
    options = {
      theme = theme,
      section_separators = '',
      component_separators = '',
    },
    sections = {
      lualine_a = { { 'filename', path = 1 } },
      lualine_b = { 'branch', 'diff' },
      lualine_c = {
        {
          'mode',
          fmt = string.lower,
          padding = { left = 1, right = 1 },
        },
      },
      lualine_x = {
        {
          function()
            return pending_count
          end,
          cond = function()
            return pending_count ~= ''
          end,
          color = { fg = colors.nord5 },
        },
        {
          function()
            return 'rec @' .. vim.fn.reg_recording()
          end,
          cond = function()
            return vim.fn.reg_recording() ~= ''
          end,
          color = { fg = '#BF616A' },
        },
        {
          'diagnostics',
          symbols = { error = 'E', warn = 'W', info = 'I', hint = 'H' },
        },
      },
      lualine_y = { 'progress' },
      lualine_z = {},
    },
  },
}
