-- exist insert mode.
vim.keymap.set("i", "jk", "<Esc>:", { desc = "Exit insert mode" })
-- save file
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
-- close window (quit)
--vim.keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit window" })
-- clear search highlight
vim.keymap.set("n", "<Esc><Esc>", ":nohlsearch<CR>", { desc = "Clear search highlight" })
-- move between splits with CTRL + HJKL
vim.keymap.set("n", "<C-Left>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<C-Down>", "<C-w>j", { desc = "Move to split below" })
vim.keymap.set("n", "<C-Up>", "<C-w>k", { desc = "Move to split above" })
vim.keymap.set("n", "<C-Right>", "<C-w>l", { desc = "Move to right split" })

-- splits
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split horizontally" })
vim.keymap.set("n", "<leader>sc", "<C-w>c", { desc = "Close split" })
vim.keymap.set("n", "<leader>so", "<C-w>o",{ desc = "Close other splits" })

-- Move line up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Duplicate line
vim.keymap.set("n", "<C-d>", ":t.<CR>", { desc = "Duplicate line" })
vim.keymap.set("v", "<C-d>", ":t'>less<CR>gv", { desc = "Duplicate selection" })

-- Selection
vim.keymap.set("n", "<C-w>", "viw", { desc = "Select word under cursor" })
vim.keymap.set("v", "<leader>d", '"_d', { desc = "Delete selection without yanking" })

vim.keymap.set("n", "<C-A-Left>", "<C-o>", { desc = "Jump back" })
vim.keymap.set("n", "<C-A-Right>", "<C-i>", { desc = "Jump forward" })

-- Jump between LSP diagnostic errors quickly
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Quickfix list navigation (useful for multi-file search results)
vim.keymap.set("n", "[q", ":cprev<CR>", { desc = "Previous quickfix item" })
vim.keymap.set("n", "]q", ":cnext<CR>", { desc = "Next quickfix item" })

-- Keep cursor in the middle of the screen during half-page jumps
vim.keymap.set("n", "<A-d>", "<C-d>zz", { desc = "Scroll down and center" })
vim.keymap.set("n", "<A-u>", "<C-u>zz", { desc = "Scroll up and center" })
vim.keymap.set("n", "<C-h>", ":Telescope keymaps<CR>", { desc = "Scroll up and center" })

-- Keep search results centered when stepping through
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search match (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search match (centered)" })

-- Select entire file (equivalent to ggVG)
vim.keymap.set("n", "<leader>a", "ggVG", { desc = "Select all text in buffer" })

-- Change/Replace word under cursor and enter insert mode immediately
vim.keymap.set("n", "<leader>cw", "*Nciw", { desc = "Change current word" })

-- Duplicate current line or visual block downward
vim.keymap.set("n", "<leader>dn", "yyp", { desc = "Duplicate line down" })

-- Change inside current line (clears line content but preserves indentation)
vim.keymap.set("n", "<leader>cc", "S", { desc = "Change line content (preserve indent)" })


vim.keymap.set("n", "<leader>h", vim.lsp.buf.hover, { desc = "Hover documentation" })

-- Select from cursor to end of line
vim.keymap.set("n", "vv", "v$", { desc = "Select to end of line" })



vim.keymap.set("n", "<leader><A-Tab>", "<C-^>", { desc = "Switch to alternate file" })
vim.keymap.set("n", "<leader><", ":vertical resize +4<CR>", {desc = "resizing the split (increasingly)"})
vim.keymap.set("n", "<leader>>", ":vertical resize -4<CR>", {desc = "resizing the split (decreasingly)"})
vim.keymap.set("n", "<leader>nf", function()
  local dir = vim.fn.expand("%:p:h")
  local filename = vim.fn.input("New file: ", dir .. "/")
  if filename ~= "" then
    vim.cmd("edit " .. filename)
  end
end, { desc = "New file (current dir)" })


vim.keymap.set("n", "<leader>nr", function()
  local old_path = vim.fn.expand("%:p")
  local dir = vim.fn.expand("%:p:h")
  local new_name = vim.fn.input("Rename to: ", vim.fn.expand("%:t"))
  if new_name ~= "" then
    local new_path = dir .. "/" .. new_name
    vim.fn.rename(old_path, new_path)
    vim.cmd("edit " .. new_path)
    vim.cmd("bdelete # ")
  end
end, { desc = "Rename current file" })

local cell_types = {
  { label = "python code", kind = "code", lang = "python" },
  { label = "julia code", kind = "code", lang = "julia" },
  { label = "kotlin code", kind = "code", lang = "kotlin" },
  { label = "cpp code", kind = "code", lang = "cpp" },
  { label = "lua code", kind = "code", lang = "lua" },
  { label = "mathematica code", kind = "code", lang = "mma" },
  { label = "markdown / prose", kind = "prose" },
  { label = "latex inline math", kind = "latex_inline" },
  { label = "latex block math", kind = "latex_block" },
  { label = "quote", kind = "quote" },
  { label = "callout: note", kind = "callout", variant = "NOTE" },
  { label = "callout: warning", kind = "callout", variant = "WARNING" },
  { label = "callout: tip", kind = "callout", variant = "TIP" },
}

local function insert_cell()
  vim.ui.select(cell_types, {
    prompt = "Cell type:",
    format_item = function(item) return item.label end,
  }, function(choice)
    if not choice then return end
    local row = vim.api.nvim_win_get_cursor(0)[1]
    local lines, cursor_row, cursor_col

    if choice.kind == "code" then
      lines = { "", "```" .. choice.lang, "", "```" }
      cursor_row, cursor_col = row + 3, 0

    elseif choice.kind == "prose" then
      lines = { "", "" }
      cursor_row, cursor_col = row + 2, 0

    elseif choice.kind == "latex_inline" then
      lines = { "$$", "" }
      -- inserted inline on its own line; cursor lands between the $ pair
      vim.api.nvim_buf_set_lines(0, row, row, false, { "$$" })
      vim.api.nvim_win_set_cursor(0, { row + 1, 1 })
      vim.cmd("startinsert")
      return

    elseif choice.kind == "latex_block" then
      lines = { "", "$$", "", "$$" }
      cursor_row, cursor_col = row + 3, 0

    elseif choice.kind == "quote" then
      lines = { "", "> " }
      cursor_row, cursor_col = row + 2, 2

    elseif choice.kind == "callout" then
      lines = { "", "> [!" .. choice.variant .. "]", "> " }
      cursor_row, cursor_col = row + 3, 2
    end

    vim.api.nvim_buf_set_lines(0, row, row, false, lines)
    vim.api.nvim_win_set_cursor(0, { cursor_row, cursor_col })
    vim.cmd("startinsert")
  end)
end

vim.keymap.set("n", "<leader>nc", insert_cell, { desc = "new cell/block" })
local jupyter_kernels = { "python3", "julia-1.13", "kotlin_kotlin" }

vim.api.nvim_create_user_command("MoltenInitAll", function()
  for _, kernel in ipairs(jupyter_kernels) do
    vim.cmd("MoltenInit " .. kernel)
  end
end, { desc = "Initialize all Jupyter kernels (Python, Julia, Kotlin, C++) on this buffer" })
