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
  },
})

require('config.options')
require('config.keymaps')

vim.cmd.colorscheme('catppuccin')
