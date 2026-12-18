return {
  "benlubas/molten-nvim",
  version = "^1.0.0",
  dependencies = { "3rd/image.nvim" },
  build = ":UpdateRemotePlugins",
  init = function()
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
    vim.g.molten_auto_open_output = true
    vim.g.molten_wrap_output = true
    vim.g.molten_virt_text_output = true
    vim.g.molten_output_win_max_height = 100
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        pcall(vim.fn["remote#host#Require"], "python3")
      end,
    })
  end,
  keys = {
    { "<leader>mo", ":MoltenInit<CR>", desc = "Initialize Molten kernel" },
    { "<leader>.", ":MoltenEvaluateOperator<CR>", desc = "Evaluate operator" },
    { "<leader>rl", ":MoltenEvaluateLine<CR>", desc = "Evaluate line" },
    { "<leader>r", ":<C-u>MoltenEvaluateVisual<CR>", mode = "v", desc = "Evaluate visual selection" },
    { "<leader>rr", ":MoltenReevaluateCell<CR>", desc = "Re-evaluate cell" },
    { "<leader>os", ":MoltenShowOutput<CR>", desc = "Show output" },
    { "<leader>oh", ":MoltenHideOutput<CR>", desc = "Hide output" },
    { "<leader>md", ":MoltenDelete<CR>", desc = "Delete cell" },
  },
}
