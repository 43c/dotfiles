-- remove netrw banner
vim.cmd("let g:netrw_banner = 0")

-- cursor always block, easier to see before and after
vim.opt.guicursor = ""

-- relative numbering except current line
vim.opt.nu = true
vim.opt.relativenumber = true

-- tab behavior
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- wrap behavior
vim.opt.wrap = false

-- setup state file paths
local state = vim.fn.stdpath("state")
vim.opt.swapfile = true
vim.opt.backup = true
vim.opt.undofile = true
vim.opt.backupdir = state .. "/backup//"
vim.opt.directory = state .. "/swap//"
vim.opt.undodir = state .. "/undo//"

-- search behavior
vim.opt.incsearch = true
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- color theming
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- min number of lines around cursor
vim.opt.scrolloff = 8

-- extra space for signs to the left of numbers
vim.opt.signcolumn = "yes"

vim.opt.backspace = {"start", "eol", "indent"}

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.isfname:append("@-@")
vim.opt.updatetime = 50
vim.opt.colorcolumn = "80"

vim.opt.mouse = "a"
vim.g.editorconfig = true
