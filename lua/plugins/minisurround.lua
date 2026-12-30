return {
  'nvim-mini/mini.surround',
  version = false,
  event = 'VeryLazy',
  opts = {
    -- flash.nvim already maps `s` (normal/visual/operator), so avoid `sa/sd/sr`
    -- prefix to prevent timeoutlen delay when pressing `s`.
    mappings = {
      add = 'gsa',
      delete = 'gsd',
      replace = 'gsr',
      find = 'gsf',
      find_left = 'gsF',
      highlight = 'gsh',
    },
    respect_selection_type = true,
  },
}
