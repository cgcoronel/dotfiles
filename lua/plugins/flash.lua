return {
	"folke/flash.nvim",
	keys = {
		{ "f", mode = { "n", "x", "o" } },
		{ "F", mode = { "n", "x", "o" } },
		{ "t", mode = { "n", "x", "o" } },
		{ "T", mode = { "n", "x", "o" } },
	},
	opts = {
		modes = {
			-- Only the f/t motions: "/" searches stay plain
			search = { enabled = false },
			char = {
				multi_line = true,
				-- ";" and "," belong to illuminate; repeat f/t with f/t (lowercase next, uppercase previous)
				keys = { "f", "F", "t", "T" },
				char_actions = function(motion)
					return {
						[motion:lower()] = "next",
						[motion:upper()] = "prev",
					}
				end,
			},
		},
	},
}
