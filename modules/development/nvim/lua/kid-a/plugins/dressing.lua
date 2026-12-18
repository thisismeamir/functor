-----------------------------------------------------------------------------
-- 3. stevearc/dressing.nvim
-----------------------------------------------------------------------------
return {
	"stevearc/dressing.nvim",
	event = "VeryLazy",
	opts = {
		input = {
			enabled = true,
			default_prompt = "Input:",
			insert_only = false, -- allow Normal-mode editing, like IntelliJ inline rename
			start_in_insert = true,
			border = "rounded",
			relative = "cursor", -- pop up right at cursor, not centered — faster visual tracking
			prefer_width = 0.35,
			win_options = {
				winblend = 0,
			},
			mappings = {
				n = { ["<Esc>"] = "Close", ["<CR>"] = "Confirm" },
				i = { ["<C-c>"] = "Close", ["<CR>"] = "Confirm", ["<Esc>"] = "Close" },
			},
		},
		select = {
			enabled = true,
			backend = { "telescope", "fzf_lua", "builtin" },
			trim_prompt = true,
			telescope = require("telescope.themes").get_cursor(), -- cursor-anchored, IntelliJ popup-menu feel
			builtin = {
				border = "rounded",
				relative = "cursor",
				max_height = 0.3,
			},
		},
	},
}
