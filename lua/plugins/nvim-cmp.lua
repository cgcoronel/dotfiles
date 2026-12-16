return {
	"hrsh7th/nvim-cmp",
	event = "InsertEnter",
	dependencies = {
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"rafamadriz/friendly-snippets",
	},
	config = function()
		local cmp = require("cmp")
		local luasnip = require("luasnip")

		require("luasnip.loaders.from_vscode").lazy_load()

		-- Jump between snippet placeholders; outside a snippet, move between windows as before
		local function jump_or_move(dir, wincmd)
			return function()
				if luasnip.locally_jumpable(dir) then
					luasnip.jump(dir)
				else
					vim.api.nvim_feedkeys(vim.keycode("<Esc><C-w>" .. wincmd), "n", false)
				end
			end
		end
		vim.keymap.set({ "i", "s" }, "<C-l>", jump_or_move(1, "l"), { silent = true })
		vim.keymap.set({ "i", "s" }, "<C-h>", jump_or_move(-1, "h"), { silent = true })

		cmp.setup({
			completion = {
				completeopt = "menu,menuone,preview,noselect",
			},
			snippet = {
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<CR>"] = cmp.mapping.confirm({
					behavior = cmp.ConfirmBehavior.Replace,
					select = true,
				}),
			}),
			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
				{
					name = "buffer",
					option = {
						get_bufnrs = function()
							-- return vim.api.nvim_list_bufs()
							return { vim.api.nvim_get_current_buf() }
						end,
					},
				},
				{ name = "path" },
			}),
		})
	end,
}
