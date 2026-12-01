local languages = require("config.languages")

return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile", "BufWritePost" },
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = languages.linters_by_ft()

		-- Skip linters whose external binary is missing instead of warning.
		local function available(linter)
			local cmd = linter.cmd
			return type(cmd) ~= "string" or vim.fn.executable(cmd) == 1
		end

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = vim.api.nvim_create_augroup("config-lint", { clear = true }),
			callback = function()
				lint.try_lint(nil, { filter = available })
			end,
		})
	end,
}
