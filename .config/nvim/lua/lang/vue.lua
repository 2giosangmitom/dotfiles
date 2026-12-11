local mise = require('config.mise')

return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'vue' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    ---@module "astrolsp"
    ---@param opts AstroLSPOpts
    opts = function(_, opts)
      table.insert(opts.servers, 'vue_ls')
      table.insert(opts.config.vtsls.filetypes, 'vue')

      opts.config.vtsls.settings = {
        vtsls = {
          tsserver = {
            globalPlugins = {
              {
                name = '@vue/typescript-plugin',
                location = vim.uv.fs_realpath(
                  vim.fs.joinpath(mise.where('npm:@vue/language-server'), 'node_modules', '@vue', 'language-server')
                ),
                languages = { 'vue' },
                configNamespace = 'typescript',
                enableForWorkspaceTypeScriptVersions = true,
              },
            },
          },
        },
      }
    end,
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        vue = { 'oxfmt' },
      },
    },
  },
}
