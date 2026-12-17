-- React / TSX helpers

vim.pack.add {
  'https://github.com/windwp/nvim-ts-autotag',
  'https://github.com/dmmulroy/ts-error-translator.nvim',
}

-- Auto close and auto rename JSX/HTML tags
require('nvim-ts-autotag').setup {}

-- Rewrite TypeScript errors in plain English.
-- Works with vtsls. The TypeScript 7 server (tsc) uses pull diagnostics,
-- which the plugin does not hook (checked 2026-12-17), so tsc errors
-- stay untranslated until the plugin supports that.
require('ts-error-translator').setup {
  servers = { 'tsc', 'vtsls' },
}
