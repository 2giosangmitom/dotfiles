return {
  'saghen/blink.cmp',
  dependencies = { 'rafamadriz/friendly-snippets' },
  event = { 'InsertEnter', 'CmdLineEnter' },
  version = vim.version.range('^1'),
  ---@module "blink-cmp"
  ---@type blink.cmp.Config
  opts = {
    keymap = { preset = 'super-tab' },
    signature = {
      enabled = true,
      window = {
        show_documentation = true,
      },
    },
    completion = {
      documentation = { auto_show = true },
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  },
  opts_extend = { 'sources.default' },
}
