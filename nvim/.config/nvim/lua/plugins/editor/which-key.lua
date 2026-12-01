return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		delay = 300,
		spec = {
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code" },
			{ "<leader>f", group = "find / terminal" },
			{ "<leader>g", group = "git" },
			{ "<leader>n", group = "notifications" },
			{ "<leader>r", group = "rename / rust" },
			{ "<leader>s", group = "search / replace" },
			{ "<leader>u", group = "ui" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer-local keymaps (which-key)",
		},
	},
}
