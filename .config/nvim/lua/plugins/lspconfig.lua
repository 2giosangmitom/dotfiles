return {
  {
    'AstroNvim/astrolsp',
    opts_extend = { 'servers' },
    event = { 'BufReadPost', 'BufNewFile' },
    dependencies = { 'neovim/nvim-lspconfig' },
    opts = function()
      ---@module "astrolsp"
      ---@type AstroLSPOpts
      local ret = {
        servers = {},
        file_operations = false,
        config = {
          ['*'] = {
            capabilities = vim.tbl_deep_extend(
              'force',
              vim.lsp.protocol.make_client_capabilities(),
              require('blink.cmp').get_lsp_capabilities(),
              {
                workspace = {
                  fileOperations = {
                    dynamicRegistration = true,
                    willRename = true,
                    didRename = true,
                  },
                },
              }
            ),
          },
        },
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
      }

      return ret
    end,
  },
}
