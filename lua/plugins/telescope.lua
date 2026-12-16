return {
	"nvim-telescope/telescope.nvim",
	cmd = "Telescope",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		local telescope = require("telescope")

		telescope.setup({
			-- Every picker uses the dropdown look: centered, prompt on top, no preview
			defaults = require("telescope.themes").get_dropdown({
				selection_caret = "  ",
				entry_prefix = "  ",
				path_display = { "smart" },
				previewer = false,
				layout_config = { width = 0.6, height = 0.5 },
				file_ignore_patterns = {
					"node_modules",
					"%.git/",
				},
			}),
			pickers = {
				-- gr in lspconfig.lua
				lsp_references = {
					show_line = false,
				},
				live_grep = {
					layout_config = { width = 0.8, height = 0.6 },
				},
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "ignore_case",
				},
			},
		})

		telescope.load_extension("fzf")

		-- Transparent like the editor: catppuccin gives floats a solid background,
		-- which showed as a dark box inside the transparent border
		vim.api.nvim_set_hl(0, "TelescopeNormal", { link = "Normal" })
		vim.api.nvim_set_hl(0, "TelescopeTitle", { fg = "#91938E" })
		vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#333a43" })
		vim.api.nvim_set_hl(0, "TelescopePromptPrefix", { fg = "#333a43" })
	end,

	keys = {
		{ "<leader>f", "<cmd>Telescope find_files<CR>", desc = "Find files" },
		{ "<leader>/", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
	},
}
