vim.g.mapleader = " "

vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.swapfile = false
vim.opt.scrolloff = 8
vim.opt.updatetime = 250 -- how long the cursor rests before the diagnostic float appears
vim.opt.list = true
vim.opt.listchars:append({ tab = "│ " })

vim.keymap.set("n", "<leader>q", ":q!<CR>")
vim.keymap.set("n", "<leader>w", ":w!<CR>")
