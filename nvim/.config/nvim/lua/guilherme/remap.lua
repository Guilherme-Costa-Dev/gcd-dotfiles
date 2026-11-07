vim.g.mapleader = " "
vim.keymap.set("n", "<leader>E", ":Neotree toggle<CR>", { silent = true })

vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')
vim.keymap.set("n", "<leader>e", "oif err != nil {<CR>}<ESC>Oreturn err<ESC>")
