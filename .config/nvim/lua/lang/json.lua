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
    dependencies = 'b0o/schemastore.nvim',
    opts = function()
      ---@module "astrolsp"
      ---@type AstroLSPOpts
      local ret = {
        config = {
          jsonls = {
            settings = {
              json = {
                schemas = require('schemastore').json.schemas(),
                validate = { enable = true },
              },
            },
          },
        },
        servers = { 'jsonls' },
      }
      return ret
    end,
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
