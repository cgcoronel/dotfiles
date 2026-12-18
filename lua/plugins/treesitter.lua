local parsers = {
	"bash",
	"css",
	"diff",
	"dockerfile",
	"gitcommit",
	"graphql",
	"html",
	"javascript",
	"json",
	"markdown_inline",
	"python",
	"sql",
	"tsx",
	"typescript",
	"yaml",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	-- The main branch does not support lazy-loading
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")

		local installed = ts.get_installed()
		local missing = vim.tbl_filter(function(parser)
			return not vim.list_contains(installed, parser)
		end, parsers)
		if #missing > 0 then
			ts.install(missing)
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("user_treesitter", {}),
			callback = function(args)
				-- No-op when there is no parser for the filetype
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
