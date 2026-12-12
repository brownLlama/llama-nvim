-- Status line at the bottom: mode, git branch, git changes, errors/warnings (nord colours)
return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-mini/mini.icons" },
	init = function()
		vim.opt.showmode = false -- lualine already shows the mode
	end,
	opts = {
		-- nord.nvim's own lualine theme (lualine ships a different "nord" that would otherwise be picked),
		-- with a clearly different Nord colour for each mode's box
		options = {
			theme = function()
				local file = vim.iter(vim.api.nvim_get_runtime_file("lua/lualine/themes/nord.lua", true))
					:find(function(path)
						return path:find("/nord.nvim/", 1, true)
					end)
				if not file then
					return "nord"
				end
				local theme = dofile(file)
				local c = require("nord.colors").palette
				local mode_colors = {
					normal = c.frost.ice, -- cyan
					insert = c.aurora.green,
					visual = c.aurora.purple,
					replace = c.aurora.red,
					command = c.aurora.yellow,
					terminal = c.aurora.orange,
				}
				for mode, color in pairs(mode_colors) do
					theme[mode] = theme[mode] or {}
					theme[mode].a = { fg = c.polar_night.origin, bg = color, gui = "bold" }
				end
				return theme
			end,
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = {
				"branch",
				{
					"diff",
					-- same counts as the line-number marks from mini.diff
					source = function()
						local s = vim.b.minidiff_summary
						return s and { added = s.add, modified = s.change, removed = s.delete }
					end,
				},
				"diagnostics",
			},
			lualine_c = {},
			lualine_x = {
				-- "recording @q" while recording a macro (no command-line row to show it any more: see noice.lua)
				{
					function()
						return require("noice").api.status.mode.get()
					end,
					cond = function()
						return package.loaded["noice"] and require("noice").api.status.mode.has()
					end,
				},
			},
			lualine_y = {},
			lualine_z = {},
		},
	},
}
