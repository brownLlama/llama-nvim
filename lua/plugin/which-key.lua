-- Popup that shows the available keys after you press the start of a combination (e.g. Space).
-- hidden = true: the key still works but isn't listed in the popup.
-- All Space (leader) key bindings live here; other keys stay in keymaps.lua, yank.lua and each plugin's file.
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		spec = {
			-- Groups shown in the popup
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git" },
			{ "<leader>n", group = "notifications" },
			{ "<leader>t", group = "toggle / undo" },
			{ "s", group = "surround" },
			{ "y", group = "copy / cut" },

			-- Files and search
			{
				"<leader>e",
				function()
					Snacks.explorer()
				end,
				desc = "File explorer",
				hidden = true,
			},
			{
				"<leader>ff",
				function()
					Snacks.picker.files()
				end,
				desc = "Find files",
			},
			{
				"<leader>fg",
				function()
					Snacks.picker.grep()
				end,
				desc = "Find text (grep)",
			},
			{
				"<leader>fw",
				function()
					Snacks.picker.grep_word()
				end,
				mode = { "n", "x" },
				desc = "Find word under cursor",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Find open buffers",
			},
			{
				"<leader>fd",
				function()
					Snacks.picker.diagnostics()
				end,
				desc = "Find errors/warnings",
			},
			{
				"<leader>r",
				function()
					-- pre-filter to files with the current file's extension (e.g. *.py)
					local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
					require("grug-far").open({
						transient = true,
						prefills = { filesFilter = ext and ext ~= "" and "*." .. ext or nil },
					})
				end,
				mode = { "n", "x" },
				desc = "Search and replace",
			},

			-- Buffers and windows
			{ "<leader>x", "<cmd>BufferCloseAllButCurrent<CR>", desc = "Close other buffers", hidden = true },
			-- split vertically, previous buffer on the left, current one on the right
			{
				"<leader>v",
				"<cmd>vsplit<CR><cmd>wincmd h<CR><cmd>BufferPrevious<CR>",
				desc = "Vertical split",
				hidden = true,
			},

			-- Git (lazygit comes from Homebrew: Mason doesn't have it)
			{
				"<leader>gg",
				function()
					Snacks.lazygit()
				end,
				desc = "Lazygit",
			},
			{
				"<leader>gb",
				function()
					Snacks.git.blame_line()
				end,
				desc = "Git blame line",
			},
			{
				"<leader>gf",
				function()
					Snacks.lazygit.log_file()
				end,
				desc = "Lazygit: this file's history",
			},
			{
				"<leader>gl",
				function()
					Snacks.lazygit.log()
				end,
				desc = "Lazygit: log",
			},

			-- Markdown
			{ "<leader>m", "<cmd>LivePreview start<CR>", desc = "Markdown preview in browser", hidden = true },

			-- Undo history, notifications and messages (Space t i / Space t d toggles: see config below)
			{
				"<leader>tu",
				function()
					Snacks.picker.undo()
				end,
				desc = "Undo history",
			},
			{
				"<leader>nh",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification history",
			},
			{
				"<leader>nd",
				function()
					Snacks.notifier.hide()
				end,
				desc = "Dismiss notifications",
			},
			{ "<leader>nm", "<cmd>Noice history<CR>", desc = "Message history" },
			{ "<leader>nl", "<cmd>Noice last<CR>", desc = "Last message" },
		},
	},
	config = function(_, opts)
		require("which-key").setup(opts)
		-- Toggles (the popup shows whether each is on or off)
		Snacks.toggle.indent():map("<leader>ti")
		Snacks.toggle.diagnostics():map("<leader>td")
	end,
}
