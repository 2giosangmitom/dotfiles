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
    'mason-org/mason-lspconfig.nvim',
    opts = {
      ensure_installed = { 'rust_analyzer' },
      automatic_enable = {
        exclude = { 'rust_analyzer' },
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
    version = vim.version.range('^9'),
    lazy = false,
  },
}
