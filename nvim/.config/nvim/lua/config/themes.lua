-- Theme registry. `aether` follows `omarchy theme set` (generated from
-- ~/.local/state/omarchy/current/theme/neovim.lua); oxocarbon/tokyonight are
-- bundled fallbacks for non-Omarchy machines.
local M = {}

local function omarchy_theme_present()
	return vim.fn.filereadable(vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")) == 1
end

M.default = omarchy_theme_present() and "aether" or "oxocarbon"

M.list = {
	"aether",
	"oxocarbon",
	"tokyonight",
}

return M
