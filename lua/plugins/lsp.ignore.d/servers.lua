return {
	"neovim/nvim-lspconfig",
	lazy = false,
	dependencies = { "saghen/blink.cmp", "williamboman/mason-lspconfig.nvim" },
	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		-- Python
		vim.lsp.config("basedpyright", {
			capabilities = capabilities,
			root_dir = function(bufnr, on_dir)
				local root = vim.fs.root(bufnr, { "pyproject.toml", "setup.py" })
				on_dir(root)
			end,
		})

		-- TS/JS + Vue: vtsls handles TS/JS + Vue (via @vue/typescript-plugin),
		-- vue_ls runs alongside in hybrid mode for SFC/template features
		local vue_language_server_path = vim.fn.stdpath("data")
			.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

		local vue_plugin = {
			name = "@vue/typescript-plugin",
			location = vue_language_server_path,
			languages = { "vue" },
			configNamespace = "typescript",
		}

		vim.lsp.config.vtsls = {
			capabilities = capabilities,
			filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
			settings = {
				vtsls = {
					tsserver = {
						globalPlugins = { vue_plugin },
					},
				},
			},
		}
		vim.lsp.enable("vtsls")

		vim.lsp.config.vue_ls = {
			capabilities = capabilities,
			filetypes = { "vue" },
			init_options = {
				vue = {
					hybridMode = true,
				},
			},
		}
		vim.lsp.enable("vue_ls")

		-- Add new server configs above this line as languages are added.
		-- Servers that are simple mason-lspconfig auto-enables (lua_ls, ruff,
		-- jsonls) need nothing here — they're just listed in mason.lua.
	end,
}
