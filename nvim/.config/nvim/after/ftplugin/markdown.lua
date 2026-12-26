vim.opt_local.conceallevel = 2

vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.textwidth = 0

-- move by screen line instead of file line
vim.keymap.set({ "n", "v" }, "j", "gj", { buffer = true })
vim.keymap.set({ "n", "v" }, "k", "gk", { buffer = true })
