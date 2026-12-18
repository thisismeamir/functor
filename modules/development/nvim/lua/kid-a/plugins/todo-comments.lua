return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("todo-comments").setup({})
    vim.keymap.set("n", "<leader>to", "<cmd>TodoTelescope<CR>", { desc = "Find TODOs" })
  end,
}
