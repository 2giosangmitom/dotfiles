return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'jsdoc', 'javascript', 'typescript' },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        javascript = { 'oxfmt' },
        typescript = { 'oxfmt' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'vtsls' },
    },
  },
}
