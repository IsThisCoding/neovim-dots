-- Linters for what the LSPs don't already cover.
-- Python is left out on purpose: the ruff LSP already reports those.
local eslint_configs = {
	"eslint.config.js",
	"eslint.config.mjs",
	"eslint.config.cjs",
	"eslint.config.ts",
	".eslintrc",
	".eslintrc.js",
	".eslintrc.cjs",
	".eslintrc.json",
	".eslintrc.yml",
	".eslintrc.yaml",
}

return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			c = { "cpplint" },
			cpp = { "cpplint" },
			html = { "htmlhint" },
			go = { "golangcilint" },
			markdown = { "markdownlint-cli2" },
			cmake = { "cmakelint" },
		}

		local function try_lint()
			lint.try_lint()
			-- eslint errors out without a config, so only run it in projects that have one
			local ft = vim.bo.filetype
			if ft:match("^javascript") or ft:match("^typescript") or ft == "vue" or ft == "svelte" then
				if vim.fs.root(0, eslint_configs) then
					lint.try_lint("eslint_d")
				end
			end
		end

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = vim.api.nvim_create_augroup("lint", { clear = true }),
			callback = try_lint,
		})

		vim.keymap.set("n", "<leader>ll", try_lint, { desc = "Trigger linting for current file" })
	end,
}
