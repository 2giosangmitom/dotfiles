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
    'mason-org/mason-lspconfig.nvim',
    opts = {
      ensure_installed = { 'jsonls' },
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
