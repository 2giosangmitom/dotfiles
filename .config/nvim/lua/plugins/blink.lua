return {
  'saghen/blink.cmp',
  dependencies = { 'rafamadriz/friendly-snippets' },
  event = { 'InsertEnter', 'CmdLineEnter' },
  version = '^1',
  ---@module "blink-cmp"
  ---@type blink.cmp.Config
  opts = {
    snippets = {
      preset = 'default',
    },
    keymap = { preset = 'super-tab' },
    signature = {
      enabled = true,
      window = {
        show_documentation = true,
      },
    },
    completion = {
      menu = {
        draw = {
          treesitter = { 'lsp' },
        },
      },
      documentation = {
        auto_show = true,
      },
    },
    cmdline = {
      enabled = true,
      completion = {
        list = {
          selection = {
            preselect = false,
          },
        },
      },
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  },
  opts_extend = { 'sources.default' },
}
