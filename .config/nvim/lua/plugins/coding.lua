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
    dev = true,
    opts = {},
  },

  {
    'neovim/nvim-lspconfig',
    opts = {
      servers = {
        mise = {},
        gdscript = {},
      },
    },
  },
}
