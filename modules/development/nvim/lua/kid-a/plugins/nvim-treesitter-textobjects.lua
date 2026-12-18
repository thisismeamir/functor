return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",

	config = function()
		require("nvim-treesitter-textobjects").setup({
			select = {
				lookahead = true,

				selection_modes = {
					["@parameter.outer"] = "v",
					["@function.outer"] = "V",
					["@class.outer"] = "V",
					["@conditional.outer"] = "V",
					["@loop.outer"] = "V",
				},

				include_surrounding_whitespace = false,
			},
		})
		-- Treesitter textobjects
		local ts_select = require("nvim-treesitter-textobjects.select")

		local function select_textobject(query)
			return function()
				ts_select.select_textobject(query, "textobjects")
			end
		end

		-- Functions
		vim.keymap.set({ "x", "o" }, "af", select_textobject("@function.outer"), {
			desc = "Select around function",
		})

		vim.keymap.set({ "x", "o" }, "if", select_textobject("@function.inner"), {
			desc = "Select inside function",
		})

		-- Classes
		vim.keymap.set({ "x", "o" }, "ac", select_textobject("@class.outer"), {
			desc = "Select around class",
		})

		vim.keymap.set({ "x", "o" }, "ic", select_textobject("@class.inner"), {
			desc = "Select inside class",
		})

		-- Parameters
		vim.keymap.set({ "x", "o" }, "aa", select_textobject("@parameter.outer"), {
			desc = "Select around parameter",
		})

		vim.keymap.set({ "x", "o" }, "ia", select_textobject("@parameter.inner"), {
			desc = "Select inside parameter",
		})

		-- Conditionals
		vim.keymap.set({ "x", "o" }, "ai", select_textobject("@conditional.outer"), {
			desc = "Select around conditional",
		})

		vim.keymap.set({ "x", "o" }, "ii", select_textobject("@conditional.inner"), {
			desc = "Select inside conditional",
		})

		-- Loops
		vim.keymap.set({ "x", "o" }, "al", select_textobject("@loop.outer"), {
			desc = "Select around loop",
		})

		vim.keymap.set({ "x", "o" }, "il", select_textobject("@loop.inner"), {
			desc = "Select inside loop",
		})

		-- Treesitter block navigation
		vim.keymap.set("n", "[f", function()
			require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
		end, { desc = "Previous function" })

		vim.keymap.set("n", "]f", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
		end, { desc = "Next function" })

		vim.keymap.set("n", "[F", function()
			require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
		end, { desc = "Previous function end" })

		vim.keymap.set("n", "]F", function()
			require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
		end, { desc = "Next function end" })

		vim.keymap.set("n", "[c", function()
			require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
		end, { desc = "Previous class" })

		vim.keymap.set("n", "]c", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
		end, { desc = "Next class" })

		vim.keymap.set("n", "[C", function()
			require("nvim-treesitter-textobjects.move").goto_previous_end("@class.outer", "textobjects")
		end, { desc = "Previous class end" })

		vim.keymap.set("n", "]C", function()
			require("nvim-treesitter-textobjects.move").goto_next_end("@class.outer", "textobjects")
		end, { desc = "Next class end" })
    		-- Code cells (for notebook-style markdown)
		vim.keymap.set({ "x", "o" }, "ib", select_textobject("@code_cell.inner"), {
			desc = "Select inside code cell",
		})

		vim.keymap.set({ "x", "o" }, "ab", select_textobject("@code_cell.outer"), {
			desc = "Select around code cell",
		})

		vim.keymap.set("n", "]b", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@code_cell.inner", "textobjects")
		end, { desc = "Next code cell" })

		vim.keymap.set("n", "[b", function()
			require("nvim-treesitter-textobjects.move").goto_previous_start("@code_cell.inner", "textobjects")
		end, { desc = "Previous code cell" })
	end,
}
