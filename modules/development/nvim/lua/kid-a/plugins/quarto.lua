return {
	"quarto-dev/quarto-nvim",
	ft = { "quarto", "markdown" },
	dependencies = {
		"jmbuhr/otter.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	config = function()
		require("quarto").activate()
		require("quarto").setup({
			lspFeatures = {
				enabled = true,
				languages = { "python", "julia", "kotlin", "cpp" },
				chunks = "all",
				diagnostics = { enabled = true, triggers = { "BufWritePost" } },
				completion = { enabled = true },
			},
			codeRunner = {
				enabled = true,
				default_method = "molten",
				ft_runners = {
					lua = "iron",
					mma = "iron",
					wolfram = "iron",
				},
				never_run = { "yaml" },
			},
		})

		local runner = require("quarto.runner")
		vim.keymap.set("n", "<leader><C-CR>", runner.run_cell, { desc = "run cell" })
		vim.keymap.set("n", "<leader><C-a>", runner.run_above, { desc = "run cell and above" })
		vim.keymap.set("n", "<leader><C-A>", runner.run_all, { desc = "run all cells" })
		vim.keymap.set("v", "<leader><C-CR>", runner.run_range, { desc = "run visual range" })

		vim.keymap.set("n", "<leader><C-m>", function()
			require("kid-a.mma_export").run_mma_cell_with_image()
		end, { desc = "Run Mathematica cell + auto-insert plot image" })
	end,
}
