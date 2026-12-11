return {
  'AstroNvim/astrolsp',
  opts_extend = { 'servers' },
  event = { 'BufReadPost', 'BufNewFile' },
  dependencies = { 'neovim/nvim-lspconfig' },
  opts = {
    servers = {},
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
}
