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
    ---@module "astrolsp"
    ---@param opts AstroLSPOpts
    opts = function(_, opts)
      opts = opts or {}
      opts.config.jsonls = {
        settings = {
          json = {
            schemas = require('schemastore').json.schemas(),
            validate = { enable = true },
          },
        },
      }
      vim.list_extend(opts.servers, { 'jsonls' })
      return opts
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
