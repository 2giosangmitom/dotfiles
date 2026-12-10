return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'json', 'jsonc' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'jsonls' },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        json = { 'oxfmt' },
      },
    },
  },
}
