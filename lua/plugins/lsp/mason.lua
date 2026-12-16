return {
	"mason-org/mason.nvim",
	-- Only installs missing servers, so it loads after the UI; lspconfig.lua puts its bin on PATH
	event = "VeryLazy",
	cmd = { "Mason", "MasonInstall", "MasonUpdate" },
	dependencies = { "mason-org/mason-lspconfig.nvim" },
	config = function()
		require("mason").setup()
		require("mason-lspconfig").setup({
			ensure_installed = { "ts_ls", "lua_ls" },
			-- Servers are enabled explicitly in lspconfig.lua
			automatic_enable = false,
		})
	end,
}
