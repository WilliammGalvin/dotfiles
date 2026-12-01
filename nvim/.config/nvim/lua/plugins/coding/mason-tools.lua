-- Installs the formatters and linters that Mason can provide. LSP servers are
-- handled by mason-lspconfig (see plugins/coding/lsp.lua).
return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "mason-org/mason.nvim" },
	lazy = false,
	opts = {
		ensure_installed = require("config.languages").mason_tools(),
		run_on_start = true,
	},
}
