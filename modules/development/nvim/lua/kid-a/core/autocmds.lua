vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight yanked text",
	group = vim.api.nvim_create_augroup("kid-a-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	desc = "Trim trailing whitespace and blank lines on save",
	group = vim.api.nvim_create_augroup("kid-a-trim-whitespace", { clear = true }),
	pattern = "*",
	callback = function()
		local ft = vim.bo.filetype
		if ft == "markdown" or ft == "tex" then
			return
		end
		local save_cursor = vim.fn.getpos(".")
		pcall(function()
			vim.cmd([[%s/\s\+$//e]])
		end)
		pcall(function()
			vim.cmd([[%s/\n\+\%$//e]])
		end)
		vim.fn.setpos(".", save_cursor)
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	desc = "Restore cursor position on file open",
	group = vim.api.nvim_create_augroup("kid-a-restore-cursor", { clear = true }),
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.api.nvim_create_autocmd("VimResized", {
	desc = "Auto-resize splits on window resize",
	group = vim.api.nvim_create_augroup("kid-a-resize-splits", { clear = true }),
	callback = function()
		vim.cmd("tabdo wincmd =")
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	desc = "Close certain filetypes with q",
	group = vim.api.nvim_create_augroup("kid-a-quick-close", { clear = true }),
	pattern = { "help", "qf", "man" },
	callback = function(event)
		vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "tex", "plaintex" },
    callback = function()
        vim.opt_local.linebreak = true
        vim.opt_local.wrap = true
        vim.opt_local.breakindent = true
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "tex", "plaintex" },
    callback = function()
        vim.opt_local.list = false
    end,
})

vim.api.nvim_create_autocmd("CursorHold", {
	desc = "Autosave on inactivity",
	group = vim.api.nvim_create_augroup("kid-a-autosave", { clear = true }),
	pattern = "*",
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
			vim.cmd("silent! write")
		end
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	desc = "LSP keymaps",
	group = vim.api.nvim_create_augroup("kid-a-lsp-keymaps", { clear = true }),
	callback = function(event)
		local opts = { buffer = event.buf }
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
		vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover docs" }))
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
		vim.keymap.set(
			"n",
			"<leader>ca",
			vim.lsp.buf.code_action,
			vim.tbl_extend("force", opts, { desc = "Code action" })
		)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Find references" }))

		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
			desc = "Code action",
		})
	end,
})
