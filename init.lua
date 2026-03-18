vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4         -- A <Tab> in the file counts for 4 spaces
vim.opt.shiftwidth = 4      -- Number of spaces for auto-indentation
vim.opt.softtabstop = 4     -- Number of spaces the <Tab> key inserts/deletes
vim.opt.expandtab = true 
vim.opt.number = true
vim.opt.relativenumber = false

require("config.lazy")

vim.cmd.colorscheme("tokyonight") -- change to your theme
