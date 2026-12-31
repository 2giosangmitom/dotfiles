return {
  {
    'saghen/blink.cmp',
    opts = {
      cmdline = {
        completion = {
          menu = { auto_show = false },
        },
      },
      completion = {
        menu = { border = 'rounded' },
        documentation = { window = { border = 'rounded' } },
      },
      signature = { window = { border = 'rounded' } },
    },
  },

  {
    '2giosangmitom/sqmeow.nvim',
    cmd = 'Sqmeow',
    lazy = true,
    dev = true,
    opts = {},
  },

  {
    'neovim/nvim-lspconfig',
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        mise = {},
        gdscript = {},
      },
    },
  },
}
