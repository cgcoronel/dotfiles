return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		require("gitsigns").setup({
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},
			signcolumn = true,
			watch_gitdir = {
				follow_files = true,
			},
			attach_to_untracked = true,
			-- Buffer-local, so <CR> keeps working in quickfix, help and other non-file buffers
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")
				vim.keymap.set("n", "<CR>", function()
					gitsigns.nav_hunk("next")
				end, { buffer = bufnr })
				vim.keymap.set("n", "<Backspace>", function()
					gitsigns.nav_hunk("prev")
				end, { buffer = bufnr })
			end,
		})
	end,
}
