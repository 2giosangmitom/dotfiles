return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'yaml' },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        yaml = { 'oxfmt' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = function()
      ---@module "astrolsp"
      ---@type AstroLSPOpts
      local ret = {
        config = {
          yamlls = {
            settings = {
              yaml = {
                schemaStore = {
                  enable = false,
                },
                schemas = require('schemastore').yaml.schemas(),
              },
            },
          },
        },
        servers = { 'yamlls' },
      }

      return ret
    end,
  },
}
