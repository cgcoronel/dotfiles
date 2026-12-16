return {
	"RRethy/vim-illuminate",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		delay = 200,
		large_file_cutoff = 2000,
		large_file_overrides = {
			providers = { "lsp" },
		},
		filetypes_denylist = {
			"NvimTree",
			"TelescopePrompt",
			"alpha",
			"dashboard",
			"help",
			"markdown",
			"gitcommit",
		},
	},
	config = function(_, opts)
		require("illuminate").configure(opts)

		local function map(key, dir, buffer)
			vim.keymap.set("n", key, function()
				require("illuminate")["goto_" .. dir .. "_reference"](false)
			end, { desc = dir:sub(1, 1):upper() .. dir:sub(2) .. " Reference", buffer = buffer })
		end

		map(";", "next")
		-- "," instead of <C-;>, which iTerm does not send; flit repeats f/t with f/t
		map(",", "prev")

		vim.api.nvim_set_hl(0, "IlluminatedWordRead", { bg = "#272932" })
	end,
}
