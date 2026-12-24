return {
  {
    'nvim-treesitter/nvim-treesitter',
    opts = { ensure_installed = { 'vue', 'css', 'scss' } },
  },

  {
    'neovim/nvim-lspconfig',
    opts = {
      servers = {
        vue_ls = {},
        vtsls = {},
      },
    },
  },

  {
    'neovim/nvim-lspconfig',
    opts = function(_, opts)
      local mise = require('config.mise')

      table.insert(opts.servers.vtsls.filetypes, 'vue')
      LazyVim.extend(opts.servers.vtsls, 'settings.vtsls.tsserver.globalPlugins', {
        {
          name = '@vue/typescript-plugin',
          location = vim.uv.fs_realpath(
            vim.fs.joinpath(mise.where('npm:@vue/language-server'), 'node_modules', '@vue', 'language-server')
          ),
          languages = { 'vue' },
          configNamespace = 'typescript',
          enableForWorkspaceTypeScriptVersions = true,
        },
      })
    end,
  },
}
