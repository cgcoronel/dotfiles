local cache_file = vim.fn.stdpath("cache") .. "/neovim-project-dirs"

-- Every git repository under ~/projects/xepelin, up to three folders deep
local scan_cmd = {
	"fd",
	"--hidden",
	"--no-ignore",
	"--absolute-path",
	"--prune",
	"--max-depth",
	"4",
	"--exclude",
	"node_modules",
	"--format",
	"{//}",
	"^\\.git$",
	vim.fn.expand("~/projects/xepelin"),
}

-- Startup reads the cached list; the scan runs in the background for the next start
local function load_projects()
	local projects = vim.uv.fs_stat(cache_file) and vim.fn.readfile(cache_file) or {}

	if #projects == 0 then
		projects = vim.fn.systemlist(scan_cmd)
		if vim.v.shell_error ~= 0 then
			return {}
		end
		vim.fn.writefile(projects, cache_file)
		return projects
	end

	vim.system(scan_cmd, { text = true }, function(result)
		if result.code == 0 then
			local lines = vim.split(result.stdout, "\n", { trimempty = true })
			vim.schedule(function()
				vim.fn.writefile(lines, cache_file)
			end)
		end
	end)

	return projects
end

return {
	"coffebar/neovim-project",
	opts = function()
		return {
			projects = load_projects(),
			picker = {
				type = "telescope",
				preview = {
					enabled = false,
				},
				opts = {
					layout_strategy = "center",
					layout_config = {
						width = 0.6,
						height = 0.5,
					},
					sorting_strategy = "ascending",
				},
			},
		}
	end,
	init = function()
		vim.opt.sessionoptions:append("globals")
	end,
	-- telescope is not a dependency: lazy.nvim loads it when <C-p> opens the picker
	dependencies = {
		"nvim-lua/plenary.nvim",
		"Shatur/neovim-session-manager",
	},
	keys = {
		{ "<C-p>", "<cmd>NeovimProjectDiscover<CR>", desc = "Projects" },
	},
	-- Required by the plugin to restore the session on startup
	lazy = false,
	priority = 100,
}
