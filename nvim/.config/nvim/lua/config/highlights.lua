-- Shared highlight tweaks. Applied on every ColorScheme event so switching
-- themes keeps the transparent background and custom accent colors.
local M = {}

local clear = {
	"NormalFloat",
	"FloatBorder",
	"SignColumn",
	"LineNr",
	"CursorLineNr",
	"EndOfBuffer",
	"FoldColumn",
	"MsgArea",
	"StatusLine",
	"StatusLineNC",
	"TabLineFill",
}

local overrides = {
	CursorLineNr = { fg = "#9db89a", bold = true, bg = "none" },
	Visual = { bg = "#3b4a3a" },
	Search = { fg = "#161616", bg = "#9db89a" },
	IncSearch = { fg = "#161616", bg = "#ee5396" },
	WinSeparator = { fg = "#393939", bg = "none" },
}

function M.apply()
	for _, group in ipairs(clear) do
		vim.api.nvim_set_hl(0, group, { bg = "none" })
	end
	for group, spec in pairs(overrides) do
		vim.api.nvim_set_hl(0, group, spec)
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("config-highlights", { clear = true }),
	callback = M.apply,
})

return M
