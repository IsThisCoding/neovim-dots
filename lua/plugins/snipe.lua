-- Buffer menu only; vim.ui.select is handled by fzf-lua (see pickers.lua).
return {
	"leath-dub/snipe.nvim",
	keys = {
		{
			"gb",
			function()
				require("snipe").open_buffer_menu()
			end,
			desc = "Open Snipe buffer menu",
		},
	},
	opts = {},
}
