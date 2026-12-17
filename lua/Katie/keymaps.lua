-- Set the mapleader
vim.g.mapleader = " "

vim.keymap.set("n", "<leader>ef", vim.cmd.Ex)

-- Tab explortation
vim.keymap.set("n", "<C-.>", "gt")
vim.keymap.set("n", "<C-,>", "gT")
vim.keymap.set("n", "<C-/>", vim.cmd.tabclose)

-- Terminal
vim.keymap.set("n", "<leader>ot", function()
    vim.cmd("botright vsplit | terminal")
    vim.cmd("startinsert")
end)
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
