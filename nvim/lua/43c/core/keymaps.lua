local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "move lines down in visual mode" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "move lines down in visual mode" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "join next line to current but keep cursor position" })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "half page down with cursor recenter" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "half page up with cursor recenter" })

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)
