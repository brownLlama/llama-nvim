-- noice.nvim: the : command line and / search open in a popup about a quarter of the way
-- down the screen (its suggestions appear right under it), and Neovim's messages
-- appear as small pop-ups, so the empty command-line row at the bottom is removed (cmdheight = 0).
-- Notifications (vim.notify) stay with snacks' notifier.
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = { "MunifTanjim/nui.nvim" },
	init = function()
		vim.opt.cmdheight = 0 -- no empty row under the status line; noice shows the command line instead
	end,
	opts = {
		-- snacks' notifier keeps handling notifications (Space n h / Space n d)
		notify = { enabled = false },
		lsp = {
			-- LSP progress ("indexing…") stays out of the way; hover and signature docs use Markdown rendering
			progress = { enabled = false },
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
		},
		presets = {
			long_message_to_split = true, -- long output (e.g. :messages) opens in a split instead of a pop-up
			lsp_doc_border = true, -- border around hover docs (K)
		},
		views = {
			-- Command-line popup a bit above the middle: about 28% down the screen, centred left-right
			cmdline_popup = { position = { row = "28%", col = "50%" } },
			-- Completion menu (noice draws it, so Neovim's own menu settings don't apply):
			-- rounded border, at most 8 rows and 40 columns; colours in theme.lua
			popupmenu = {
				size = { max_height = 8, max_width = 40 },
				border = { style = "rounded", padding = { 0, 1 } },
				win_options = { scrolloff = 0 }, -- the global scrolloff (18) made the list scroll early
			},
		},
	},
}
