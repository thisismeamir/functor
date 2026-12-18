-- file: lua/kid-a/wolfram_export.lua

local M = {}

-- Find the fenced code block (mma/wolfram) under the cursor and return its
-- content, plus the line number just after the closing ``` fence.
local function get_mma_cell()
  local bufnr = vim.api.nvim_get_current_buf()
  local parser = vim.treesitter.get_parser(bufnr, "markdown")
  local tree = parser:parse()[1]
  local root = tree:root()

  local query = vim.treesitter.query.parse(
    "markdown",
    [[
    (fenced_code_block
      (info_string) @lang
      (code_fence_content) @content) @block
    ]]
  )

  local cursor_row = vim.api.nvim_win_get_cursor(0)[1] - 1
  local match_block, match_content_text, match_end_row

  for _, match, _ in query:iter_matches(root, bufnr, 0, -1) do
    local lang_node, content_node, block_node
    for id, node in pairs(match) do
      local name = query.captures[id]
      if name == "lang" then lang_node = node end
      if name == "content" then content_node = node end
      if name == "block" then block_node = node end
    end
    if lang_node and block_node then
      local lang_text = vim.treesitter.get_node_text(lang_node, bufnr)
      local sr, _, er, _ = block_node:range()
      if (lang_text == "mma" or lang_text == "wolfram") and cursor_row >= sr and cursor_row <= er then
        match_block = block_node
        match_content_text = content_node and vim.treesitter.get_node_text(content_node, bufnr) or ""
        match_end_row = er -- 0-indexed row of closing ``` fence
      end
    end
  end

  if not match_block then
    return nil
  end

  return match_content_text, match_end_row
end

-- Poll for a file to appear, then insert a markdown image line after `after_line`
-- (0-indexed) if it isn't already present.
local function watch_and_insert_image(path, after_line, bufnr, tries)
  tries = tries or 0
  if tries > 40 then -- ~20s timeout at 500ms interval
    return
  end

  local stat = vim.loop.fs_stat(path)
  if stat then
    vim.schedule(function()
      local lines = vim.api.nvim_buf_get_lines(bufnr, after_line + 1, after_line + 2, false)
      local img_line = string.format("![%s](%s)", vim.fn.fnamemodify(path, ":t:r"), path)
      if lines[1] ~= img_line then
        vim.api.nvim_buf_set_lines(bufnr, after_line + 1, after_line + 1, false, { "", img_line })
      end
    end)
    return
  end

  vim.defer_fn(function()
    watch_and_insert_image(path, after_line, bufnr, tries + 1)
  end, 500)
end

function M.run_mma_cell_with_image()
  local content, end_row = get_mma_cell()
  if not content then
    vim.notify("Cursor not inside an mma/wolfram code cell", vim.log.levels.WARN)
    return
  end

  local bufnr = vim.api.nvim_get_current_buf()

  -- Run the cell as usual via quarto's runner (routes to iron per ft_runners)
  require("quarto.runner").run_cell()

  -- Collect every Export["path", ...] call in the cell
  for path in content:gmatch('Export%s*%[%s*"([^"]+)"') do
    watch_and_insert_image(path, end_row, bufnr, 0)
  end
end

return M
