-- Default colorscheme for fresh installs without saved state.
-- `config.actions.themes.restore()` (called from lazy.lua) overrides this
-- with the saved theme, or `config.themes.default` (aether on Omarchy).
return {
	"nyoom-engineering/oxocarbon.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		vim.opt.termguicolors = true
		vim.opt.background = "dark"
		-- Only force oxocarbon when no saved theme and no Omarchy theme exists.
		-- Otherwise let themes.restore() pick aether/saved choice.
		local saved = vim.fn.stdpath("data") .. "/colorscheme.txt"
		local omarchy = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")
		if vim.fn.filereadable(saved) == 0 and vim.fn.filereadable(omarchy) == 0 then
			vim.cmd.colorscheme("oxocarbon")
		end
	end,
}
