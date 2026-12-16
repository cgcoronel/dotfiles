local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = false
opt.signcolumn = "auto"
opt.termguicolors = true
opt.wrap = false
opt.scrolloff = 5

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true

opt.lazyredraw = true
opt.updatetime = 250
opt.timeoutlen = 400

opt.undofile = true
opt.backup = false
opt.writebackup = false

opt.clipboard = "unnamedplus"
opt.ttimeoutlen = 0

-- ftplugins re-add "o" on FileType, so it has to be removed after them
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("user_formatoptions", {}),
	callback = function()
		vim.opt_local.formatoptions:remove("o")
	end,
})
