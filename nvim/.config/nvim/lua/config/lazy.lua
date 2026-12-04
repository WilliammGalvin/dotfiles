local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "plugins.coding" },
		{ import = "plugins.editor" },
		{ import = "plugins.syntax" },
		{ import = "plugins.ui" },
	},
	install = { colorscheme = { "aether", "habamax" } },
	checker = { enabled = false },
	change_detection = { notify = false },
})

-- Omarchy owns the theme: always use the generated aether colorscheme,
-- falling back to built-in habamax when it is unavailable (non-Omarchy).
local ok = pcall(vim.cmd.colorscheme, "aether")
if not ok then
	vim.cmd.colorscheme("habamax")
end
