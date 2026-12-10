return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'toml' },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        toml = { 'oxfmt' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'tombi' },
    },
  },
}
