return {
	"nosduco/remote-sshfs.nvim",
	dependencies = { "ibhagwan/fzf-lua", "nvim-lua/plenary.nvim" },
	opts = {
		ui = { picker = "fzf-lua" },
	},
	config = function()
		require("remote-sshfs").setup({
			ui = { picker = "fzf-lua" },
			connections = {
				ssh_configs = { -- which ssh configs to parse for hosts list
					vim.fn.expand("$HOME") .. "/.ssh/config",
					"/etc/ssh/ssh_config",
				},
				ssh_known_hosts = vim.fn.expand("$HOME") .. "/.ssh/known_hosts",
				sshfs_args = { -- arguments to pass to the sshfs command
					"-o reconnect",
					"-o ConnectTimeout=5",
				},
			},
			mounts = {
				base_dir = vim.fn.expand("$HOME") .. "/.sshfs/", -- base directory for mount points
				unmount_on_exit = true, -- run sshfs as foreground, will unmount on vim exit
			},
			handlers = {
				on_connect = {
					change_dir = true, -- when connected change vim working directory to mount point
				},
				on_disconnect = {
					clean_mount_folders = false, -- remove mount point folder on disconnect/unmount
				},
				on_edit = {}, -- not yet implemented
			},
			log = {
				enabled = false,
				truncate = false,
				types = {
					all = false,
					util = false,
					handler = false,
					sshfs = false,
				},
			},
		})

		local api = require("remote-sshfs.api")
		vim.keymap.set("n", "<leader>rc", api.connect, {})
		vim.keymap.set("n", "<leader>rd", api.disconnect, {})
		vim.keymap.set("n", "<leader>re", api.edit, {})

		-- NOTE: the old telescope find_files/live_grep override (falling back to
		-- builtin.find_files/live_grep when not connected) doesn't have a direct
		-- fzf-lua equivalent wired up here yet. remote-sshfs's own fzf-lua picker
		-- mode may already handle the connected/disconnected branching internally
		-- — worth verifying in practice once you're connected to a host, since I
		-- can't test this against a live SSH session from here.
	end,
}
