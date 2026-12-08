-- Disable netrw plugin
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local opt = vim.opt

-- UI
opt.relativenumber = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.winborder = 'rounded'
opt.laststatus = 3
opt.conceallevel = 2
opt.winblend = 0

-- Editor
opt.confirm = true
opt.smoothscroll = true
opt.jumpoptions = 'view'
opt.inccommand = 'nosplit'

-- Indent
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.expandtab = true
opt.shiftround = true
opt.smartindent = true

require('vim._core.ui2').enable({
  msg = { targets = 'msg' },
})
