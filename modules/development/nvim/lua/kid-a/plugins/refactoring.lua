return {
  -----------------------------------------------------------------------------
  -- 1. ThePrimeagen/refactoring.nvim
  -- AST-aware refactoring operations (Extract, Inline, Debug Print)
  -----------------------------------------------------------------------------
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "lewis6991/async.nvim",
    },
    config = function()
      local refactoring = require("refactoring")
      refactoring.setup({})

      vim.keymap.set({ "n", "x" }, "<leader>rt", function()
        refactoring.select_refactor()
      end, { desc = "Refactor: Select Refactor (Refactor This)" })

      vim.keymap.set("x", "<leader>re", function()
        refactoring.refactor("Extract Function")
      end, { desc = "Refactor: Extract Function" })

      vim.keymap.set("x", "<leader>ref", function()
        refactoring.refactor("Extract Function To File")
      end, { desc = "Refactor: Extract Function To File" })

      vim.keymap.set("x", "<leader>rv", function()
        refactoring.refactor("Extract Variable")
      end, { desc = "Refactor: Extract Variable" })

      vim.keymap.set("x", "<leader>rb", function()
        refactoring.refactor("Extract Block")
      end, { desc = "Refactor: Extract Block" })

      vim.keymap.set("x", "<leader>rbf", function()
        refactoring.refactor("Extract Block To File")
      end, { desc = "Refactor: Extract Block To File" })

      vim.keymap.set({ "n", "x" }, "<leader>ri", function()
        refactoring.refactor("Inline Variable")
      end, { desc = "Refactor: Inline Variable" })

      vim.keymap.set("n", "<leader>rI", function()
        refactoring.refactor("Inline Function")
      end, { desc = "Refactor: Inline Function" })

      vim.keymap.set("n", "<leader>rp", function()
        refactoring.debug.printf({ below = false })
      end, { desc = "Refactor: Debug Print" })

      vim.keymap.set("n", "<leader>rc", function()
        refactoring.debug.cleanup({})
      end, { desc = "Refactor: Debug Cleanup" })
    end,
  },
}
