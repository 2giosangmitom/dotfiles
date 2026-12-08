local icons = require("config.icons")

-- Disable netrw plugin
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local opt = vim.opt

-- UI
opt.relativenumber = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.winborder = "rounded"
opt.list = true
opt.laststatus = 3
opt.conceallevel = 2

-- Editor
opt.confirm = true
opt.smoothscroll = true
opt.jumpoptions = "view"
opt.inccommand = "nosplit"

-- Indent
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.expandtab = true
opt.shiftround = true
opt.smartindent = true

require("vim._core.ui2").enable({
	msg = { targets = "msg" },
})

vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
			[vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
			[vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
			[vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
		},
	},
})
