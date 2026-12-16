return {
	"coffebar/neovim-project",
	opts = function()
		return {
			projects = vim.fn.systemlist({
				"fd",
				"--hidden",
				"--no-ignore",
				"--absolute-path",
				"--prune",
				"--max-depth",
				"4",
				"--exclude",
				"node_modules",
				"--format",
				"{//}",
				"^\\.git$",
				vim.fn.expand("~/projects/xepelin"),
			}),
			picker = {
				type = "telescope",
				preview = {
					enabled = false,
				},
				opts = {
					layout_strategy = "center",
					layout_config = {
						width = 0.6,
						height = 0.5,
					},
					sorting_strategy = "ascending",
				},
			},
		}
	end,
	init = function()
		vim.opt.sessionoptions:append("globals")
	end,
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"Shatur/neovim-session-manager",
	},
	keys = {
		{ "<C-p>", "<cmd>NeovimProjectDiscover<CR>", desc = "Projects" },
	},
	lazy = false,
	priority = 100,
}
