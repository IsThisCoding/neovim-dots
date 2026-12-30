return {
	"saghen/blink.cmp",
	dependencies = "rafamadriz/friendly-snippets",

	-- use a release tag to download pre-built binaries
	version = "*",
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		-- 'default' for mappings similar to built-in completion
		-- 'super-tab' for mappings similar to vscode (tab to accept, arrow keys to navigate)
		-- 'enter' for mappings similar to 'super-tab' but with 'enter' to accept
		-- See the full "keymap" documentation for information on defining your own keymap.

		keymap = {
			["<c-space>"] = { "show", "show_documentation", "hide_documentation" },
			["<c-e>"] = { "cancel", "fallback" },
			["<tab>"] = {
				"accept",
				"snippet_forward",
				"fallback",
			},
			["<c-y>"] = { "select_and_accept", "fallback" },
			["<c-k>"] = { "select_prev", "fallback" },
			["<up>"] = { "select_prev", "fallback" },
			["<c-j>"] = { "select_next", "fallback" },
			["<down>"] = { "select_next", "fallback" },
		},

		appearance = {
			-- Set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
			-- Adjusts spacing to ensure icons are aligned
			nerd_font_variant = "mono",
		},

		-- Default list of enabled providers defined so that you can extend it
		-- elsewhere in your config, without redefining it, due to `opts_extend`
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},
	},
	opts_extend = { "sources.default" },
}
