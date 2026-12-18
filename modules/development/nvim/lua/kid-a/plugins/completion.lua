return {
  "saghen/blink.cmp",
  version = "*",
  config = function()
    require("blink.cmp").setup({
      keymap = {
                preset = "default",
                ["<Tab>"] = {"accept", "fallback"},
            },
      appearance = {
        nerd_font_variant = "mono",
      },
      sources = {
        default = { "lsp", "path", "buffer" },
      },
    })
  end,
}
