require("config.lazy")
require("config.keymaps")
require("config.lsp")
require("config.theme_control").setup()

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.clipboard = "unnamedplus"
vim.opt.autoread = true
vim.opt.undofile = true
