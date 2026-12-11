return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'rust' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      ---@type table<string,vim.lsp.Config>
      config = {
        ['rust-analyzer'] = {
          on_attach = function(_, bufnr)
            vim.keymap.set('n', '<leader>ca', function()
              vim.cmd.RustLsp('codeAction')
            end, { silent = true, buffer = bufnr })
            vim.keymap.set('n', 'K', function()
              vim.cmd.RustLsp({ 'hover', 'actions' })
            end, { silent = true, buffer = bufnr })
          end,
        },
      },
    },
  },

  {
    'mrcjkb/rustaceanvim',
    dependencies = 'mfussenegger/nvim-dap',
    version = vim.version.range('^9'),
    lazy = false,
  },
}
