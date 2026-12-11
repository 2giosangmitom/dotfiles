return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'jsdoc', 'javascript', 'typescript', 'jsx', 'tsx' },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        javascript = { 'oxfmt' },
        typescript = { 'oxfmt' },
        javascriptreact = { 'oxfmt' },
        typescriptreact = { 'oxfmt' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    ---@module "astrolsp"
    ---@type AstroLSPOpts
    opts = {
      servers = { 'vtsls' },
      config = {
        vtsls = {
          filetypes = {
            'javascript',
            'javascriptreact',
            'typescript',
            'typescriptreact',
          },
        },
      },
    },
  },
}
