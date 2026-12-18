return {
  "saghen/blink.cmp",
  version = "*",

  dependencies = {
    "L3MON4D3/LuaSnip",
    "rafamadriz/friendly-snippets",
  },

  config = function()
    local blink = require("blink.cmp")

    blink.setup({
      keymap = {
        preset = "default",

        ["<Tab>"] = {
          "snippet_forward",
          "accept",
          "fallback",
        },

        ["<S-Tab>"] = {
          "snippet_backward",
          "fallback",
        },
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,
        },
      },

      snippets = {
        preset = "luasnip",
      },

      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
        },
      },
    })
  end,
}
