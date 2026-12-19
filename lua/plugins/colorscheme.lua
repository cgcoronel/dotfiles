return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	lazy = false,

	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			transparent_background = true,
			-- Explicit list: auto_integrations scanned every installed plugin on each startup
			auto_integrations = false,
			integrations = {
				cmp = true,
				flash = true,
				gitsigns = true,
				illuminate = { enabled = true, lsp = false },
				mason = true,
				telescope = true,
			},

			color_overrides = {
				mocha = {
					rosewater = "#F2D3BF",
					flamingo = "#ED8274",
					pink = "#F29E74",
					mauve = "#CFBAFA",
					red = "#ED8274",
					maroon = "#F07178",
					peach = "#F29E74",
					yellow = "#FFCC66",
					green = "#A6CC70",
					teal = "#95E6CB",
					sky = "#95E6CB",
					sapphire = "#73D0FF",
					blue = "#73D0FF",
					lavender = "#CFBAFA",

					text = "#CBCCC6",
					subtext1 = "#B3B5AF",
					subtext0 = "#91938E",

					overlay2 = "#828894",
					overlay1 = "#707A8C",
					overlay0 = "#5C6773",

					surface2 = "#3D424D",
					surface1 = "#343944",
					surface0 = "#2A2E38",

					base = "#1B1C24",
					mantle = "#171820",
					crust = "#14151B",
				},
			},

			custom_highlights = function(colors)
				return {
					Comment = {
						fg = colors.overlay0,
						italic = true,
					},
					["@keyword"] = {
						fg = colors.peach,
					},
					["@keyword.function"] = {
						fg = colors.peach,
					},
					["@function"] = {
						fg = colors.yellow,
					},
					["@function.call"] = {
						fg = colors.yellow,
					},
					["@string"] = {
						fg = colors.green,
					},
					["@type"] = {
						fg = colors.teal,
					},
					["@variable"] = {
						fg = colors.text,
					},
					["@variable.parameter"] = {
						fg = colors.peach,
						italic = true,
					},

					IlluminatedWordRead = { bg = "#272932" },

					-- Transparent like the editor: catppuccin gives floats a solid background,
					-- which showed as a dark box inside the transparent border
					TelescopeNormal = { link = "Normal" },
					TelescopeTitle = { fg = "#91938E" },
					TelescopeBorder = { fg = "#333a43" },
					TelescopePromptPrefix = { fg = "#333a43" },
				}
			end,
		})

		vim.cmd.colorscheme("catppuccin-mocha")
	end,
}
