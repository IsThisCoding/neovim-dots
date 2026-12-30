-- Installs every Mason tool this config relies on, so a fresh machine gets
-- the same LSPs, formatters, linters and debuggers on first launch.
-- Names are Mason package names (see :Mason), not lspconfig server names.
--
-- Not available through Mason; install with the system package manager:
--   racket (racket-langserver + `raco fmt`), c3fmt, qmlls6 (qt6-declarative)
return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "williamboman/mason.nvim" },
	event = "VeryLazy",
	opts = {
		ensure_installed = {
			-- LSPs
			"basedpyright",
			"bash-language-server",
			"c3-lsp",
			"clangd",
			"emmet-language-server",
			"gopls",
			"jdtls",
			"json-lsp",
			"lua-language-server",
			"marksman",
			"neocmakelsp",
			"ocaml-lsp",
			"postgres-language-server",
			"rust-analyzer",
			"slint-lsp",
			"svelte-language-server",
			"tailwindcss-language-server",
			"tinymist",
			"vtsls",
			"vue-language-server",
			"yaml-language-server",

			-- Formatters
			"biome",
			"clang-format",
			"cmakelang",
			"gofumpt",
			"goimports",
			"ocamlformat",
			"oxfmt",
			"pgformatter",
			"prettierd",
			"shfmt",
			"stylua",

			-- Linters
			"cmakelint",
			"cpplint",
			"eslint_d",
			"golangci-lint",
			"htmlhint",
			"markdownlint-cli2",
			"ruff",
			"shellcheck",

			-- Debuggers
			"codelldb",

			-- Other
			"markdown-toc",
			"tree-sitter-cli",
		},
		run_on_start = true,
		start_delay = 3000, -- ms; let the UI settle first
	},
}
