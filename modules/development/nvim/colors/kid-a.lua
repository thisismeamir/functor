vim.g.colors_name = "kid-a"

-- normal text
vim.api.nvim_set_hl(0, "Normal", { fg = "#ffffff", bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#ffffff", bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { fg = "#ffffff", bg = "none" })

-- line numbering
vim.api.nvim_set_hl(0, "LineNr", { fg = "#5c5c5c", bg = "none" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ffffff", bg = "none", bold = true })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#3e3e3e" })

-- comments
vim.api.nvim_set_hl(0, "Comment", { fg = "#707070", bg = "none", italic = true })


-- Special Comments
vim.api.nvim_set_hl(0, "TodoFgTODO", { fg = "#ffcc00", bold = true })
vim.api.nvim_set_hl(0, "TodoFgNOTE", { fg = "#00b4ff", bold = true })
vim.api.nvim_set_hl(0, "TodoFgFIXME", { fg = "#ff4d4d", bold = true })
vim.api.nvim_set_hl(0, "TodoFgHACK", { fg = "#ff8800", bold = true })

local palette = {
  fg       = "#ffffff",  -- base text
  comment  = "#707070",  -- dim gray
  dim      = "#5c5c5c",  -- line numbers, punctuation
  ldim     = "#9a9a9a" ,
  red      = "#ff6b6b",  -- keywords, errors
  cyan     = "#5fd7d7",  -- functions, types
  green    = "#8fd694",  -- strings
  yellow   = "#e5c07b",  -- constants, numbers
  magenta  = "#c792ea",  -- special/keywords-alt (operators, imports)
  orange   = "#e5a15c",
}

-- Colors for coding specific text
vim.api.nvim_set_hl(0, "@keyword", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@keyword.function", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@keyword.return", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@function", { fg = palette.cyan, bg = "none" })
vim.api.nvim_set_hl(0, "@function.call", { fg = palette.cyan, bg = "none" })
vim.api.nvim_set_hl(0, "@string", { fg = palette.green, bg = "none" })
vim.api.nvim_set_hl(0, "@type", { fg = palette.cyan, bg = "none", italic = true })
vim.api.nvim_set_hl(0, "@number", { fg = palette.yellow, bg = "none" })
vim.api.nvim_set_hl(0, "@constant", { fg = palette.yellow, bg = "none" })

vim.api.nvim_set_hl(0, "@variable", { fg = palette.fg, bg = "none" })
vim.api.nvim_set_hl(0, "@variable.parameter", { fg = palette.fg, bg = "none", italic = true })
vim.api.nvim_set_hl(0, "@variable.builtin", { fg = palette.red, bg = "none", italic = true })
vim.api.nvim_set_hl(0, "@operator", { fg = palette.orange, bg = "none" })
vim.api.nvim_set_hl(0, "@punctuation.bracket", { fg = palette.ldim, bg = "none" })
vim.api.nvim_set_hl(0, "@punctuation.delimiter", { fg = palette.ldim, bg = "none" })
vim.api.nvim_set_hl(0, "@property", { fg = palette.fg, bg = "none" })
vim.api.nvim_set_hl(0, "@field", { fg = palette.fg, bg = "none" })
vim.api.nvim_set_hl(0, "@constructor", { fg = palette.magenta, bg = "none" })

vim.api.nvim_set_hl(0, "@keyword.import", { fg = palette.magenta, bg = "none" })
vim.api.nvim_set_hl(0, "@keyword.conditional", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@keyword.repeat", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@keyword.exception", { fg = palette.red, bg = "none" })

vim.api.nvim_set_hl(0, "@tag", { fg = palette.red, bg = "none" })
vim.api.nvim_set_hl(0, "@tag.attribute", { fg = palette.cyan, bg = "none", italic = true })
vim.api.nvim_set_hl(0, "@tag.delimiter", { fg = palette.ldim, bg = "none" })

vim.api.nvim_set_hl(0, "@markup.heading", { fg = palette.fg, bg = "none", bold = true })
vim.api.nvim_set_hl(0, "@markup.strong", { fg = palette.fg, bg = "none", bold = true })
vim.api.nvim_set_hl(0, "@markup.italic", { fg = palette.fg, bg = "none", italic = true })
vim.api.nvim_set_hl(0, "@markup.link", { fg = palette.cyan, bg = "none", underline = true })
vim.api.nvim_set_hl(0, "@markup.raw", { fg = palette.green, bg = "none" })
vim.api.nvim_set_hl(0, "@markup.list", { fg = palette.orange, bg = "none" })

vim.api.nvim_set_hl(0, "IncSearch", { fg = "#000000", bg = palette.yellow })
vim.api.nvim_set_hl(0, "Search", { fg = "#000000", bg = palette.yellow })
vim.api.nvim_set_hl(0, "CurSearch", { fg = "#000000", bg = palette.orange })

vim.api.nvim_set_hl(0, "IblIndent", { fg = palette.dim, bg = "none" })
vim.api.nvim_set_hl(0, "IblScope", { fg = palette.ldim, bg = "none" })


