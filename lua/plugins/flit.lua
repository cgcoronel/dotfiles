return {
	"ggandor/flit.nvim",
	keys = {
		{ "f", mode = { "n", "x", "o" } },
		{ "F", mode = { "n", "x", "o" } },
		{ "t", mode = { "n", "x", "o" } },
		{ "T", mode = { "n", "x", "o" } },
	},
	dependencies = {
		"ggandor/leap.nvim",
		"tpope/vim-repeat",
	},
	opts = {
		keys = { f = "f", F = "F", t = "t", T = "T" },
		labeled_modes = "v",
		multiline = true,
	},
}
