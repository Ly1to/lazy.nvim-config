return {
  "hedyhli/outline.nvim",

  keys = {
    { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle Outline" },
  },

  opts = {
    outline_window = {
      position = "right",
      width = 25,
      focus_on_open = false,
      center_on_jump = true,
    },
    keymaps = {
      goto_location = "<CR>",
    },
  },
}
