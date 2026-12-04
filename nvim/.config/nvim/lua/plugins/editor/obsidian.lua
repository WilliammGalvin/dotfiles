local vault = "~/vault"

return {
	"obsidian-nvim/obsidian.nvim",
	version = "*",
	ft = "markdown",
	-- Without an existing vault, obsidian.nvim errors on every Markdown
	-- buffer; stay dormant until the vault directory exists.
	cond = function()
		return vim.fn.isdirectory(vim.fn.expand(vault)) == 1
	end,
	---@module 'obsidian'
	---@type obsidian.config
	opts = {
		legacy_commands = false,
		ui = { enable = false },
		workspaces = {
			{ name = "vault", path = vault },
		},
	},
}
