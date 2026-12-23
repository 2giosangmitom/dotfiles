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
    ---@module "astrolsp"
    ---@param opts AstroLSPOpts
    opts = function(_, opts)
      opts = opts or {}
      opts.config.yamlls = {
        settings = {
          yaml = {
            schemaStore = {
              enable = false,
            },
            schemas = require('schemastore').yaml.schemas(),
          },
        },
      }
      table.insert(opts.servers, 'yamlls')
      return opts
    end,
  },
}
