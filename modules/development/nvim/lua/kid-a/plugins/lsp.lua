return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"clangd",
					"pyright",
					"kotlin_lsp",
					"ts_ls",
					"lua_ls",
					"hls",
					"gopls",
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		dependencies = { "williamboman/mason-lspconfig.nvim" },
		init = function()
			vim.filetype.add({
				extension = { dk = "dedukt" },
			})
		end,
		config = function()
			local dedukt_bin = vim.fn.exepath("dedukt")
			if dedukt_bin == "" then
				dedukt_bin = vim.fn.expand("~/.cargo/bin/dedukt")
			end

			vim.lsp.config("dedukt", {
				cmd = { dedukt_bin, "lsp" },
				filetypes = { "dedukt" },
				root_dir = function(bufnr, on_dir)
					local fname = vim.api.nvim_buf_get_name(bufnr)
					local root = vim.fs.root(bufnr, { ".git", "Cargo.toml" }) or vim.fs.dirname(fname)
					on_dir(root)
				end,
			})

			local servers = {
				"clangd",
				"pyright",
				"kotlin_lsp",
				"ts_ls",
				"lua_ls",
				"hls",
				"gopls",
				"dedukt",
			}
			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
			end

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if client and client.name == "dedukt" and vim.lsp.completion then
						vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
					end
				end,
			})

			vim.diagnostic.config({
				virtual_text = {
					prefix = ">",
				},
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
			})
		end,
	},
}
