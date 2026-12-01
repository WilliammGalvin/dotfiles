return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		current_line_blame_opts = { delay = 300 },
	},
	keys = {
		{
			"]h",
			function()
				require("gitsigns").nav_hunk("next")
			end,
			desc = "Next hunk",
		},
		{
			"[h",
			function()
				require("gitsigns").nav_hunk("prev")
			end,
			desc = "Previous hunk",
		},
		{
			"<leader>gs",
			function()
				require("gitsigns").stage_hunk()
			end,
			desc = "Stage hunk",
		},
		{
			"<leader>gr",
			function()
				require("gitsigns").reset_hunk()
			end,
			desc = "Reset hunk",
		},
		{
			"<leader>gp",
			function()
				require("gitsigns").preview_hunk()
			end,
			desc = "Preview hunk",
		},
		{
			"<leader>gb",
			function()
				require("gitsigns").blame_line({ full = true })
			end,
			desc = "Blame line",
		},
		{
			"<leader>gB",
			function()
				require("gitsigns").toggle_current_line_blame()
			end,
			desc = "Toggle inline blame",
		},
		{
			"<leader>gd",
			function()
				require("gitsigns").diffthis()
			end,
			desc = "Diff against index",
		},
		{
			"<leader>gs",
			function()
				require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end,
			mode = "v",
			desc = "Stage selected lines",
		},
		{
			"<leader>gr",
			function()
				require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end,
			mode = "v",
			desc = "Reset selected lines",
		},
	},
}
