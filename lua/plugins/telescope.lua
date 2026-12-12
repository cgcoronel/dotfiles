return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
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
			defaults = {
				selection_caret = "  ",
				entry_prefix = "  ",
				path_display = { "smart" },
				sorting_strategy = "ascending",

				previewer = false,
				layout_strategy = "center",
				layout_config = {
					prompt_position = "top",
					width = 0.6,
					height = 0.5,
				},

				file_ignore_patterns = {
					"node_modules",
					"%.git/",
				},
			},
			pickers = {
				find_files = {
					previewer = false,
					theme = "dropdown",
					layout_config = {
						width = 0.6,
						height = 0.5,
					},
				},

				lsp_references = {
					show_line = false,
				},
				lsp_definitions = {
					show_line = false,
				},
				lsp_implementations = {
					show_line = false,
				},
				lsp_declarations = {
					show_line = false,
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

		vim.api.nvim_set_hl(0, "TelescopeBorder", {
			fg = "#333a43",
		})

		vim.api.nvim_set_hl(0, "TelescopePromptPrefix", {
			fg = "#333a43",
			bg = "NONE",
		})
	end,

    keys = {
    {
        "<leader>f",
        function()
            require("telescope.builtin").find_files(
                require("telescope.themes").get_dropdown({
                    previewer = false,
                    layout_config = {
                        width = 0.6,
                        height = 0.5,
                    },
                })
            )
        end,
        desc = "Find files",
    },
    {
        "<leader>/",
        function()
            require("telescope.builtin").live_grep(
                require("telescope.themes").get_dropdown({
                    previewer = false,
                    layout_config = {
                        width = 0.8,
                        height = 0.6,
                    },
                })
            )
        end,
        desc = "Live grep",
    },
},
}
