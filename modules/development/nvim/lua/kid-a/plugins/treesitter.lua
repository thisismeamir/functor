return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    ts.setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })

    local ensure_installed = {
      "c", "cpp", "python", "java", "kotlin",
      "typescript", "javascript", "tsx", "vue",
      "lua", "markdown", "markdown_inline",
      "http", "json", "yaml", "bash", "vimdoc",
    }

    -- Install only what's missing
    local installed = ts.get_installed and ts.get_installed() or {}
    local installed_set = {}
    for _, lang in ipairs(installed) do
      installed_set[lang] = true
    end
    local to_install = vim.tbl_filter(function(lang)
      return not installed_set[lang]
    end, ensure_installed)

    if #to_install > 0 then
      ts.install(to_install)
    end

    -- Highlighting + indent: enabled per-buffer, main branch no longer does this via setup()
    local ts_filetypes = vim.list_extend({ "dedukt" }, ensure_installed)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = ts_filetypes,
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match) or args.match
        local ok = pcall(vim.treesitter.start, args.buf, lang)
        if ok then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
