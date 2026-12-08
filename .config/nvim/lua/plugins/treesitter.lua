return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	opts_extend = { "ensure_installed" },
	opts = {
		ensure_installed = {},
	},
	config = function(_, opts)
		local TS = require("nvim-treesitter")
		TS.setup(opts)
		TS.install(opts.ensure_installed)
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
