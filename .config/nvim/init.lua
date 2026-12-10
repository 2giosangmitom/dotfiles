--- 2giosangmitom's Neovim configuration

vim.pack.add({
  'https://github.com/zuqini/zpack.nvim',
})

-- Use <Space> as leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require('zpack').setup({
  spec = {
    { import = 'plugins' },
    { import = 'lang' },
  },
  defaults = {
    lazy = true,
    version = false,
  },
})

require('vim._core.ui2').enable({
  msg = { targets = 'msg' },
})
require('config.keymaps')

vim.opt.rtp:append('~/Projects/sqmeow.nvim')
