
local kernelspecs = {
  python = {
    kernelspec = {
      display_name = "Python 3",
      language = "python",
      name = "python3",
    },
    language_info = {
      name = "python",
    },
  },

  julia = {
    kernelspec = {
      display_name = "Julia 1.13",
      language = "julia",
      name = "julia-1.13",
    },
    language_info = {
      name = "julia",
    },
  },

  kotlin = {
    kernelspec = {
      display_name = "Kotlin (kotlin)",
      language = "kotlin",
      name = "kotlin_kotlin",
    },
    language_info = {
      name = "kotlin",
    },
  },

  cpp = {
    kernelspec = {
      display_name = "C++17",
      language = "C++17",
      name = "xcpp17",
    },
    language_info = {
      name = "c++",
    },
  },
}

local function new_notebook(filename, lang)
  local spec = kernelspecs[lang]

  if not spec then
    print(
      "Error: unknown language '"
        .. tostring(lang)
        .. "'. Valid: "
        .. table.concat(vim.tbl_keys(kernelspecs), ", ")
    )
    return
  end

  local notebook = {
    cells = {
      {
        cell_type = "markdown",
        id = "intro",
        metadata = vim.empty_dict(),
        source = { "" },
      },
    },
    metadata = {
      kernelspec = spec.kernelspec,
      language_info = spec.language_info,
    },
    nbformat = 4,
    nbformat_minor = 5,
  }

  local ipynb_path = filename .. ".ipynb"
  local md_path = filename .. ".md"

  local file = io.open(ipynb_path, "w")
  if not file then
    print("Error: Could not open new notebook file for writing.")
    return
  end
  file:write(vim.json.encode(notebook))
  file:close()

  -- Pair the ipynb with a markdown representation, then open the markdown
  local result = vim.fn.system({
    "jupytext",
    "--set-formats",
    "ipynb,md:markdown",
    ipynb_path,
  })
  if vim.v.shell_error ~= 0 then
    print("jupytext pairing failed: " .. result)
    return
  end

  vim.cmd.edit(vim.fn.fnameescape(md_path))
end

vim.api.nvim_create_user_command("NewNotebook", function(opts)
  local args = vim.split(opts.args, " ")
  local filename, lang = args[1], args[2]

  if not filename or not lang then
    print("Usage: :NewNotebook <filename> <python|julia|kotlin|cpp>")
    return
  end

  new_notebook(filename, lang)
end, {
  nargs = "*",
  complete = function(_, cmdline)
    local parts = vim.split(cmdline, " ")

    if #parts == 3 then
      return vim.tbl_keys(kernelspecs)
    end

    return {}
  end,
})
