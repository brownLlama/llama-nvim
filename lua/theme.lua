-- Nord colour theme (gbprod/nord.nvim), plus the colour tweaks below
return {
	"gbprod/nord.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("nord").setup({
			on_highlights = function(hl, c)
				-- Git changes (mini.diff line numbers, explorer)
				hl.Added = { fg = c.aurora.green }
				hl.Changed = { fg = c.aurora.yellow }
				hl.Removed = { fg = c.aurora.red }
				hl.MiniDiffSignAdd = { link = "Added" }
				hl.MiniDiffSignChange = { link = "Changed" }
				hl.MiniDiffSignDelete = { link = "Removed" }

				-- grug-far's +/~/- markers in results (its defaults are GitHub green/red, not Nord)
				hl.GrugFarResultsAddIndicator = { link = "Added" }
				hl.GrugFarResultsChangeIndicator = { link = "Changed" }
				hl.GrugFarResultsRemoveIndicator = { link = "Removed" }

				-- Dashboard title (snacks.lua): BROWN in Nord orange, LLAMA in Nord frost cyan
				hl.DashboardBrown = { fg = c.aurora.orange, bold = true }
				hl.DashboardLlama = { fg = c.frost.ice, bold = true }

				-- Neovim's own defaults that nord.nvim doesn't set (pastel green/red otherwise)
				hl.OkMsg = { fg = c.aurora.green }
				hl.DiagnosticUnderlineOk = { sp = c.aurora.green, underline = true }
				hl.DiagnosticDeprecated = { sp = c.aurora.red, strikethrough = true }

				-- Search: current match frost cyan, match while typing blue, no underline
				hl.CurSearch = { fg = c.polar_night.origin, bg = c.frost.ice }
				hl.IncSearch = { fg = c.snow_storm.brightest, bg = c.frost.artic_ocean }

				-- Completion menu: dark background with a frost border, typed letters highlighted in cyan
				hl.Pmenu = { fg = c.snow_storm.origin, bg = c.polar_night.origin }
				hl.PmenuBorder = { fg = c.frost.artic_water, bg = c.polar_night.origin }
				hl.PmenuSel = { fg = c.snow_storm.brightest, bg = c.polar_night.brighter, bold = true }
				hl.PmenuMatch = { fg = c.frost.ice, bold = true }
				hl.PmenuMatchSel = { fg = c.frost.ice, bg = c.polar_night.brighter, bold = true }
				hl.PmenuKind = { fg = c.aurora.purple }
				hl.PmenuKindSel = { fg = c.aurora.purple, bg = c.polar_night.brighter }
				hl.PmenuExtra = { fg = c.polar_night.light }
				hl.PmenuExtraSel = { fg = c.polar_night.light, bg = c.polar_night.brighter }
				hl.PmenuSbar = { bg = c.polar_night.bright }
				hl.PmenuThumb = { bg = c.frost.artic_water }
				-- noice.nvim draws the menu itself; point its colours at the ones above
				hl.NoicePopupmenu = { link = "Pmenu" }
				hl.NoicePopupmenuBorder = { link = "PmenuBorder" }
				hl.NoicePopupmenuSelected = { link = "PmenuSel" }
				hl.NoicePopupmenuMatch = { link = "PmenuMatch" }

				hl.Conceal = { fg = c.polar_night.brightest }
				hl["@variable"] = { fg = c.snow_storm.origin }

				-- Copied text flash (autocmds.lua) and other occurrences of the word under the cursor
				hl.YankHighlight = { fg = c.polar_night.origin, bg = c.aurora.orange }
				hl.MiniCursorword = { bg = c.polar_night.brightest }
				hl.MiniCursorwordCurrent = { link = "CursorLine" } -- the word under the cursor itself looks plain
			end,
		})
		vim.cmd.colorscheme("nord")
	end,
}
