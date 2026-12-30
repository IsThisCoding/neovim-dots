-- Keys only exist in typst buffers, so <leader>t* doesn't clash with the terminal maps.
local function tp(fn)
	return function()
		require("typst-preview")[fn]()
	end
end

return {
	"al-kot/typst-preview.nvim",
	opts = {},
	keys = {
		{ "<leader>ts", tp("start"), ft = "typst", desc = "Start Typst preview" },
		{ "<leader>tq", tp("stop"), ft = "typst", desc = "Stop Typst preview" },
		{ "<leader>tn", tp("next_page"), ft = "typst", desc = "Next page" },
		{ "<leader>tp", tp("prev_page"), ft = "typst", desc = "Previous page" },
		{ "<leader>tr", tp("refresh"), ft = "typst", desc = "Refresh preview" },
		{ "<leader>tgg", tp("first_page"), ft = "typst", desc = "First page" },
		{ "<leader>tG", tp("last_page"), ft = "typst", desc = "Last page" },
	},
}
