return {
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {},
		config = function(_, opts)
			local fzf = require("fzf-lua")
			fzf.setup(opts)

			-- Make fzf-lua the vim.ui.select provider (covers LSP code actions
			-- and anything else that calls vim.ui.select), replacing snipe's
			-- old override.
			fzf.register_ui_select()

			vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "live grep" })
			vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "find buffers" })
			vim.keymap.set("n", "<leader>fh", fzf.help_tags, { desc = "plugins help" })
			vim.keymap.set("n", "<leader>fr", fzf.lsp_references, { desc = "find references" })
			vim.keymap.set("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "find document symbols" })
			vim.keymap.set("n", "<leader>fps", fzf.lsp_live_workspace_symbols, { desc = "find project symbols" })
			vim.keymap.set("n", "<leader>gd", fzf.lsp_definitions, { desc = "go to symbol definition" })
			vim.keymap.set("n", "<leader>cs", fzf.colorschemes, { desc = "change colorscheme" })
			vim.keymap.set("n", "<leader>fe", fzf.diagnostics_document, { desc = "find errors" })
			vim.keymap.set("n", "<leader>fm", fzf.manpages, { desc = "find manpages" })
			vim.keymap.set({ "n", "v" }, "<leader>ca", fzf.lsp_code_actions, { desc = "code actions" })
		end,
	},
	{
		"dmtrKovalenko/fff.nvim",
		build = function()
			-- this will download prebuild binary or try to use existing rustup toolchain to build from source
			-- (if you are using lazy you can use gb for rebuilding a plugin if needed)
			require("fff.download").download_or_build_binary()
		end,
		-- if you are using nixos
		-- build = "nix run .#release",
		opts = { -- (optional)
			debug = {
				enabled = true, -- we expect your collaboration at least during the beta
				show_scores = true, -- to help us optimize the scoring system, feel free to share your scores!
			},
		},
		-- No need to lazy-load with lazy.nvim.
		-- This plugin initializes itself lazily.
		lazy = false,
		keys = {
			{
				"ff", -- try it if you didn't it is a banger keybinding for a picker
				function()
					require("fff").find_files()
				end,
				desc = "FFFind files",
			},
		},
	},
}
