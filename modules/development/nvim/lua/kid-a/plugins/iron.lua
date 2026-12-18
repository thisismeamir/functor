return {
  "Vigemus/iron.nvim",
  config = function()
    local iron = require("iron.core")
    iron.setup({
      config = {
        scratch_repl = true,
        repl_definition = {
          lua = {
            command = { "luajit" },
         },
          mma = {
            command = {"/usr/local/bin/wolfram"}
          }
        },
        repl_open_cmd = require("iron.view").split.vertical.botright(0.4),
      },
      keymaps = {
        send_motion = "<leader>.,",
        visual_send = "<leader>.v",
        send_file = "<leader>.f",
        send_line = "<leader>.l",
        send_until_cursor = "<leader>.u",
        exit = "<leader>rc",
      },
      highlight = {
        italic = true,
      },
    })
  end,
}
