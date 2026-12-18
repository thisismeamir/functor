vim.g.mapleader = " "

require("kid-a.core.options")
require("kid-a.core.ui")
require("kid-a.core.keymaps")
require("kid-a.core.autocmds")
require("kid-a.scientific")
require("kid-a.lazy")
require("kid-a.commands")

vim.cmd.colorscheme("kid-a")
