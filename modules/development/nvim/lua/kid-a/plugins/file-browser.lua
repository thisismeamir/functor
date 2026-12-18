return {
  "nvim-telescope/telescope-file-browser.nvim",
  dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").load_extension("file_browser")
    vim.keymap.set("n", "<leader>nb", function()
      require("telescope").extensions.file_browser.file_browser({
        path = "%:p:h",
      })
    end, { desc = "Browse & create file" })
  end,
}
