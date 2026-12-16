local smart_commit = vim.fn.stdpath("config") .. "/extra/smart-commit.sh"

-- Runs the same script as the zsh `gco` alias in a terminal split: it asks for
-- confirmation, so it needs a terminal. The split closes when the commit succeeds.
local function commit()
	vim.cmd("botright 12new")
	local win = vim.api.nvim_get_current_win()
	vim.fn.jobstart({ "sh", smart_commit }, {
		term = true,
		cwd = vim.fs.root(0, ".git") or vim.fn.getcwd(),
		on_exit = function(_, code)
			vim.schedule(function()
				if code == 0 and vim.api.nvim_win_is_valid(win) then
					vim.api.nvim_win_close(win, true)
				end
				-- Refresh the fugitive status window, if it is open
				vim.api.nvim_exec_autocmds("User", { pattern = "FugitiveChanged", modeline = false })
			end)
		end,
	})
	vim.cmd.startinsert()
end

-- Expand only when the abbreviation is the whole ":" command, never inside a search or another command
local function abbrev(lhs, rhs)
	vim.keymap.set("ca", lhs, function()
		return (vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == lhs) and rhs or lhs
	end, { expr = true })
end

return {
	"tpope/vim-fugitive",
	cmd = "Git",
	keys = {
		{ "<leader>d", "<cmd>0Git<CR><cmd>6<CR>" },
	},
	init = function()
		vim.api.nvim_create_user_command("Gco", commit, { desc = "Smart commit (extra/smart-commit.sh)" })

		abbrev("gco", "Gco")
		abbrev("gpu", "Git push")
		abbrev("gbb", "Git blame --date short")

		vim.cmd([[
       augroup fugitive_mapping
         autocmd!
         autocmd filetype fugitive nmap <buffer> <nowait> <silent> ff dv :resize 100<CR>
         autocmd filetype fugitive nmap <buffer> <nowait> <silent> o gO <C-l>:q<CR><C-h>
         autocmd filetype fugitive nmap <buffer> <nowait> <silent> a -
       augroup END
     ]])
	end,
}
