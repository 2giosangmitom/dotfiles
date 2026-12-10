return {
  'mason-org/mason-lspconfig.nvim',
  opts_extend = { 'ensure_installed', 'automatic_enable.exclude' },
  event = { 'BufReadPost', 'BufNewFile' },
  dependencies = {
    'mason-org/mason.nvim',
    {
      'neovim/nvim-lspconfig',
      dependencies = {
        'AstroNvim/astrolsp',
        opts = {
          config = { ['*'] = { capabilities = vim.lsp.protocol.make_client_capabilities() } },
          features = {
            codelens = false,
            inlay_hints = false,
            inline_completion = false,
            linked_editing_range = true,
            semantic_tokens = true,
            signature_help = true,
          },
          defaults = {
            hover = {
              silent = true,
            },
            signature_help = {
              silent = true,
              focusable = false,
            },
          },
          formatting = {
            format_on_save = {
              enabled = false,
            },
          },
        },
      },
    },
  },
  opts = {},
}
