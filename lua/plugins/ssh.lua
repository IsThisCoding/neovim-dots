return {
	"nosduco/remote-sshfs.nvim",
	dependencies = { "ibhagwan/fzf-lua", "nvim-lua/plenary.nvim" },
	opts = {
		ui = { picker = "fzf-lua" },
	},
	config = function(_, opts)
		require("remote-sshfs").setup(opts)
		local api = require("remote-sshfs.api")
		vim.keymap.set("n", "<leader>rc", api.connect, { desc = "SSH connect" })
		vim.keymap.set("n", "<leader>rd", api.disconnect, { desc = "SSH disconnect" })
		vim.keymap.set("n", "<leader>re", api.edit, { desc = "SSH edit config" })
	end,
}
