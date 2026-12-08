return {
	"nvim-mini/mini-git",
	dependencies = { "nvim-mini/mini.diff" },
	cmd = { "Git" },
	opts = {},
	config = function(_, opts)
		require("mini.git").setup(opts)
	end,
}
