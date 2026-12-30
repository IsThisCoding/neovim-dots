return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local conform = require("conform")

		conform.setup({
			format_on_save = {
				-- These options will be passed to conform.format()
				timeout_ms = 1500,
				lsp_format = "fallback",
			},

			formatters_by_ft = {
				lua = { "stylua" },
				svelte = { "prettierd", "prettier", stop_after_first = true },
				javascript = { "biome", "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier" },
				typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
				java = { "google-java-format" },
				html = { "oxfmt", "prettierd", "prettier", stop_after_first = true },
				css = { "prettierd", "prettier" },
				-- bash = { "beautysh" },
				jsonc = { "prettierd", "prettier", stop_after_first = true },
				c = { "clang-format" },
				qml = { "prettierd", "prettier", stop_after_first = true },
				typst = { "typstyle", "prettytypst", stop_after_first = true },
				verilog = { "verible" },
				ocaml = { "ocamlformat" },
				rust = {},
				racket = { "raco_fmt" },
				c3 = { "c3_fmt" },
			},
			formatters = {
				raco_fmt = { command = "raco", args = { "fmt" }, stdin = true, timeout_ms = 5000 },
				c3_fmt = { command = "c3fmt", args = { "--stdin" }, stdin = true },
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>gf", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 5000,
			})
		end, { desc = "Format file or (v) selection" })
	end,
}
