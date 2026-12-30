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
			ensure_installed = {
				"lua_ls",
				"ruff",
				"basedpyright",
				"jsonls",
				"vtsls",
				"vue_ls",
			},
			automatic_enable = {
				exclude = {
					"jdtls", -- owned by nvim-java, see lua/plugins/java.lua
					"rust_analyzer", -- owned by rustaceanvim.lua
					"vtsls", -- configured manually in servers.lua (vue plugin injection)
					"vue_ls", -- configured manually in servers.lua (hybrid mode)
				},
			},
		},
	},
}
