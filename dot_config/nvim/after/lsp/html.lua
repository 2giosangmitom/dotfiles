---@type vim.lsp.Config
return {
	settings = {
		-- Embedded CSS validation crashes if workspace/configuration returns null for css.
		css = { validate = true },
	},
}
