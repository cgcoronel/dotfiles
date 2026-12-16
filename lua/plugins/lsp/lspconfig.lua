return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
	},
	config = function()
		local group = vim.api.nvim_create_augroup("user_lsp", {})

		-- Servers installed by mason must be found even before mason loads (VeryLazy)
		local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
		if not vim.env.PATH:find(mason_bin, 1, true) then
			vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
		end

		vim.diagnostic.config({ virtual_text = false })

		-- Show line diagnostics in a float when the cursor rests
		vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
			group = group,
			callback = function()
				vim.diagnostic.open_float(nil, { focus = false })
			end,
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			group = group,
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				-- Skip clients without navigation (none-ls) so gf keeps working elsewhere
				if not client or not client:supports_method("textDocument/definition") then
					return
				end

				local opts = { buffer = args.buf, silent = true }
				local map = vim.keymap.set

				map("n", "gf", vim.lsp.buf.definition, opts)
				map("n", "gi", vim.lsp.buf.implementation, opts)
				-- nowait: otherwise the built-in grr/grn/gra/gri/grt/grx make gr wait for timeoutlen
				map("n", "gr", function()
					require("telescope.builtin").lsp_references()
				end, vim.tbl_extend("force", opts, { nowait = true }))
				map("n", "L", vim.lsp.buf.hover, opts)
				-- gr shadows the built-in grn and gra
				map("n", "<leader>r", vim.lsp.buf.rename, opts)
				map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, opts)
			end,
		})

		vim.lsp.config("*", {
			capabilities = require("cmp_nvim_lsp").default_capabilities(),
		})

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = { globals = { "vim" } },
					workspace = { checkThirdParty = false },
					telemetry = { enable = false },
				},
			},
		})

		vim.lsp.enable({ "ts_ls", "lua_ls" })
	end,
}
