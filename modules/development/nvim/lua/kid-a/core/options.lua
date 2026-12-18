-- General options --
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

-- Indentation --
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.smartindent = true

-- Searching --
vim.opt.ignorecase = true
vim.opt.smartcase  = true
vim.opt.hlsearch   = true
vim.opt.incsearch  = true

-- File Handling --
vim.opt.swapfile = false
vim.opt.backup   = false
vim.opt.undofile = true
vim.opt.undodir  = vim.fn.expand("~/.nvimundo")

-- Misc --
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- ============================================================
-- Persian / Unicode
-- ============================================================

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.fileencodings = { "utf-8", "ucs-bom", "latin1" }

-- Don't break Persian words at arbitrary characters
vim.opt.linebreak = true
vim.opt.breakindent = true

-- Makes long Persian paragraphs much easier to edit
vim.opt.wrap = true

-- Keep cursor visually useful around wrapped text
vim.opt.virtualedit = "onemore"


