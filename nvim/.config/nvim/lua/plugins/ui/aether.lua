-- Omarchy theme integration: loads the generated aether spec when
-- `omarchy theme set` has produced one. Falls back gracefully on
-- non-Omarchy machines (plugin stays installed, colorscheme just won't
-- resolve until a theme exists).
return {
	"omacom/aether.nvim",
	branch = "v3",
	name = "aether",
	lazy = false,
	priority = 1000,
	cond = function()
		return vim.fn.filereadable(vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")) == 1
	end,
	opts = function()
		-- The generated file returns a Lazy spec; reuse its color table when
		-- available so :Theme aether matches the rest of the desktop.
		local ok, spec = pcall(dofile, vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua"))
		if ok and type(spec) == "table" and spec[1] and spec[1].opts and spec[1].opts.colors then
			return { colors = spec[1].opts.colors }
		end
		return {}
	end,
}
