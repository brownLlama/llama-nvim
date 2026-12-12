-- Tabs for open buffers at the top (errors, unsaved ●); Shift-l / Shift-h to switch
return {
	"romgrk/barbar.nvim",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "nvim-mini/mini.icons" },
	keys = {
		{ "<S-l>", "<cmd>BufferNext<CR>", desc = "Next buffer" },
		{ "<S-h>", "<cmd>BufferPrevious<CR>", desc = "Previous buffer" },
	},
	init = function()
		vim.g.barbar_auto_setup = false
	end,
	opts = {
		icons = {
			diagnostics = {
				[vim.diagnostic.severity.ERROR] = { enabled = true },
				[vim.diagnostic.severity.WARN] = { enabled = true },
			},
		},
	},
}
