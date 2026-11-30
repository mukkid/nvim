vim.g.mapleader = " "

vim.g.clipboard = {
    name = "OSC 52",
    copy = {
        ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
        ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
        ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
        ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
    },
}

vim.opt.number = true          -- Show line numbers
vim.opt.relativenumber = true  -- Show relative line numbers
vim.opt.tabstop = 4            -- Number of spaces tabs count for
vim.opt.shiftwidth = 4         -- Size of an indent
vim.opt.expandtab = true       -- Use spaces instead of tabs
vim.opt.smartindent = true     -- Insert indents automatically
vim.opt.wrap = false           -- Don't wrap lines
vim.opt.ignorecase = true      -- Ignore case in search
vim.opt.smartcase = true       -- But don't ignore it when search string contains uppercase
vim.opt.hlsearch = false       -- Don't keep search matches highlighted
vim.opt.termguicolors = true   -- True color support
vim.opt.swapfile = false
vim.opt.incsearch = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "120"
vim.opt.updatetime = 50
vim.opt.cursorline = true
vim.opt.autoread = true
