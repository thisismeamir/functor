return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	opts = {
		latex = {
			enabled = true,
			render_modes = false,
			converter = { "utftex", "latex2text" },
			inline = true,
			block = true,
			highlight = "RenderMarkdownMath",
			position = "center",
			top_pad = 0,
			bottom_pad = 0,
		},
		heading = {
			enabled = true,
			sign = false,
			icons = {}, -- no icons — flat, typographic, IBM-style headers
			border = true,
			border_prefix = false,
			border_virtual = true,
			width = "full",
		},
		code = {
			enabled = true,
			sign = false,
			style = "language", -- just the language name as a title, no full block styling
			border = "thin", -- minimal separating border
			width = "full",
			left_pad = 1,
			right_pad = 1,
			above = "--", -- thin top rule
			below = "--", -- thin bottom rule
		},
		bullet = {
			enabled = true,
			icons = { "—" }, -- flat dash, no nested glyph variety
		},
		checkbox = {
			enabled = false, -- keep raw [ ] / [x], minimal
		},
		quote = {
			enabled = true,
			icon = "│",
		},
		pipe_table = {
			enabled = true,
			style = "normal",
		},
	},
}
