return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'html', 'css', 'scss' },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        html = { 'oxfmt' },
        css = { 'oxfmt' },
        scss = { 'oxfmt' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'html', 'cssls', 'tailwindcss' },
    },
  },
}
