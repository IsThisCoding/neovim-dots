-- Servers are installed by mason-tools.lua and enabled automatically by
-- mason-lspconfig. blink.cmp adds its completion capabilities to every
-- server on its own, so nothing here needs to pass `capabilities`.
return {
	{
		"williamboman/mason.nvim",
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "neovim/nvim-lspconfig", "williamboman/mason.nvim" },
		opts = {
			automatic_enable = {
				exclude = { "rust_analyzer" }, -- owned by rustaceanvim
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		lazy = false,
		config = function()
			-- Python: only attach inside a project
			vim.lsp.config("basedpyright", {
				root_dir = function(bufnr, on_dir)
					on_dir(vim.fs.root(bufnr, { "pyproject.toml", "setup.py" }))
				end,
			})

			-- Vue: vtsls handles TS/JS + Vue (via @vue/typescript-plugin),
			-- vue_ls runs alongside in hybrid mode for SFC/template features
			vim.lsp.config("vtsls", {
				filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
				settings = {
					vtsls = {
						tsserver = {
							globalPlugins = {
								{
									name = "@vue/typescript-plugin",
									location = vim.fn.stdpath("data")
										.. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
									languages = { "vue" },
									configNamespace = "typescript",
								},
							},
						},
					},
				},
			})
			vim.lsp.config("vue_ls", {
				filetypes = { "vue" },
				init_options = { vue = { hybridMode = true } },
			})

			-- Racket (not in Mason; uses the system racket install)
			vim.lsp.config("racket_langserver", {
				cmd = { "racket", "-l", "racket-langserver" },
				filetypes = { "racket" },
				root_markers = { "info.rkt", ".git" },
			})
			vim.lsp.enable("racket_langserver")

			vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "hover def" })
			vim.keymap.set("n", "<leader>e", function()
				vim.diagnostic.open_float(nil, { focusable = false })
			end, { desc = "Show Error at Cursor" })

			-- Show diagnostics in a float when the cursor rests (see updatetime)
			vim.api.nvim_create_autocmd("CursorHold", {
				group = vim.api.nvim_create_augroup("diagnostic-float", { clear = true }),
				callback = function()
					vim.diagnostic.open_float(nil, { focusable = false, source = "if_many" })
				end,
			})
		end,
	},
}
