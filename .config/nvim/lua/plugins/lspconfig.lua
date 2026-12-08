return {
  'neovim/nvim-lspconfig',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'AstroNvim/astrolsp',
    opts = {
      features = {
        codelens = false,
        inlay_hints = false,
        inline_completion = false,
        linked_editing_range = true,
        semantic_tokens = true,
        signature_help = true,
      },
      formatting = {
        format_on_save = {
          enabled = false,
        },
      },
    },
  },
  opts = function()
    local icons = require('config.icons')
    local ret = {
      ---@type vim.diagnostic.Opts
      diagnostic = {
        virtual_text = true,
        virtual_lines = true,
        update_in_insert = false,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
            [vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
            [vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
            [vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
          },
        },
      },
    }
    return ret
  end,
  config = function(_, opts)
    vim.diagnostic.config(opts.diagnostic)
  end,
}
