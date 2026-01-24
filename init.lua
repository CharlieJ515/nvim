-- disable netrw (nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- set <leader> to space
vim.g.mapleader = " "

-- share clipboard with system
if vim.fn.has("clipboard") == 1 then
  vim.opt.clipboard = "unnamedplus"
end

-- line
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.o.scrolloff = 10

-- move line up / down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { silent = true })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { silent = true })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true })

-- Move across windows with Ctrl + hjkl
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true })

-- enable 24-bit color
vim.opt.termguicolors = true

-- remap h to vertical help
vim.cmd("cabbrev h vert help")
-- clear search highlight with ESC
vim.keymap.set("n", "<Esc>", "<Esc>:nohlsearch<CR>", { noremap = true, silent = true })

-- keep selection when indenting in visual mode
vim.keymap.set("v", ">", ">gv", { noremap = true, silent = true })
vim.keymap.set("v", "<", "<gv", { noremap = true, silent = true })

-- Case insensitive search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Change # search direction
vim.keymap.set('n', '#', '*', { noremap = true, silent = true })

-- vim.opt.wrap = true
-- vim.opt.linebreak = true
-- vim.opt.breakindent = true
-- vim.opt.textwidth = 100
-- vim.opt.colorcolumn = "100"

require("config")
