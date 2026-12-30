return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      lua = { 'stylua' },
      c = { 'clang-format' },
      cpp = { 'clang-format' },
    },
    formatters = {
      ['stylua'] = {
        prepend_args = {
          '--indent-type',
          'Spaces',
          '--indent-width',
          '2',
          '--column-width',
          '80',
          '--quote-style',
          'AutoPreferSingle',
        },
      },
      ['clang-format'] = {
        prepend_args = {
          '--style={BasedOnStyle: LLVM, PointerAlignment: Left}',
        },
      },
    },
    format_on_save = {
      timeout_ms = 500,
      lsp_format = 'never',
    },
  },
}
