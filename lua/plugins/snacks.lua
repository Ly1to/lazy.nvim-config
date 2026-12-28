return {
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    -- dependencies = {
    --   { "echasnovski/mini.icons", version = false },
    -- },

    ---@type snacks.Config
    opts = {
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      explorer = { enabled = true },
      indent = { enabled = false },
      input = { enabled = true },
      picker = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
    },

    keys = {
      {
        '<leader><space>',
        function()
          Snacks.picker.smart()
        end,
        desc = 'Smart find files',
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
          Snacks.picker.grep()
        end,
        desc = 'Grep',
      },
      -- { "<leader>;", function() Snacks.picker.command_history({focus = "list"}) end, desc = "Command History" },
      {
        '<leader>n',
        function()
          Snacks.picker.notifications()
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
