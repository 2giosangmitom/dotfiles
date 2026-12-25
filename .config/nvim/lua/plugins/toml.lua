return {
  {
    'neovim/nvim-lspconfig',
    opts = {
      servers = {
        tombi = {},
        mise = {},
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
}
