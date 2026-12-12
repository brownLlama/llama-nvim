-- snacks.nvim: a collection of small modules, in alphabetical order

-- Dashboard title: "BROWN" and "LLAMA" in two Nord colours (DashboardBrown / DashboardLlama in theme.lua)
local brown = {
	"██████╗ ██████╗  ██████╗ ██╗    ██╗███╗   ██╗",
	"██╔══██╗██╔══██╗██╔═══██╗██║    ██║████╗  ██║",
	"██████╔╝██████╔╝██║   ██║██║ █╗ ██║██╔██╗ ██║",
	"██╔══██╗██╔══██╗██║   ██║██║███╗██║██║╚██╗██║",
	"██████╔╝██║  ██║╚██████╔╝╚███╔███╔╝██║ ╚████║",
	"╚═════╝ ╚═╝  ╚═╝ ╚═════╝  ╚══╝╚══╝ ╚═╝  ╚═══╝",
}
local llama = {
	"██╗     ██╗      █████╗ ███╗   ███╗ █████╗ ",
	"██║     ██║     ██╔══██╗████╗ ████║██╔══██╗",
	"██║     ██║     ███████║██╔████╔██║███████║",
	"██║     ██║     ██╔══██║██║╚██╔╝██║██╔══██║",
	"███████╗███████╗██║  ██║██║ ╚═╝ ██║██║  ██║",
	"╚══════╝╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝╚═╝  ╚═╝",
}

-- BROWN above LLAMA
local function header()
	local text = {
		{ table.concat(brown, "\n") .. "\n\n", hl = "DashboardBrown" },
		{ table.concat(llama, "\n"), hl = "DashboardLlama" },
	}
	return { text = text, align = "center", padding = 2 }
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		-- Huge files (>1.5 MB) open fast: turns off slow features (tree-sitter, LSP, folds) for them
		bigfile = { enabled = true },

		-- Start screen when you run nvim without a file: find file, recent files, config…
		dashboard = {
			enabled = true,
			-- Menu: find file, new file, find text, lazygit, quit
			preset = {
				keys = {
					{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
					{
						icon = " ",
						key = "l",
						desc = "Lazygit",
						action = function()
							Snacks.lazygit()
						end,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				header, -- "BROWN" / "LLAMA"
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},

		-- File tree sidebar (Space e); its look is set under picker.sources.explorer
		explorer = { enabled = true },

		-- Indent guides (│), with the current block's guide highlighted
		indent = { enabled = true, animate = { enabled = false } },

		-- Nicer pop-up box when Neovim asks for text (e.g. LSP rename)
		input = { enabled = true },

		-- Opens the lazygit app in a floating window via Snacks.lazygit() (no on/off switch)
		lazygit = { enabled = true },

		-- Messages appear as pop-up notifications in the corner, with a history
		notifier = { enabled = true },

		-- Fuzzy finder (files, text, buffers, diagnostics); also used for Neovim's own menus
		picker = {
			enabled = true,
			-- Rank often and recently used files higher
			matcher = { frecency = true },
			-- Plain built-in diff colours in diff previews
			previewers = {
				diff = { style = "syntax" },
			},
			sources = {
				-- File explorer (Space e): sidebar on the right, closes when you open a file
				explorer = {
					layout = { layout = { position = "right", width = 40 } },
					diagnostics = false,
					auto_close = true,
					hidden = true, -- dotfiles (.env, .gitignore…)
					ignored = true, -- files git ignores, except the junk below
					exclude = {
						".git",
						".venv",
						"__pycache__",
						".mypy_cache",
						".ruff_cache",
						".pytest_cache",
						"*.egg-info",
						"dist",
						"build",
						".terraform",
						"target",
						"*.profraw",
						".DS_Store",
					},
				},
			},
		},

		-- When you open nvim with a file, shows it before plugins finish loading
		quickfile = { enabled = true },

		-- Smooth scrolling for Ctrl-d / Ctrl-u, page jumps, zz and similar
		scroll = { enabled = true },
	},
	keys = {
		-- Code navigation in the picker (Space keys are in which-key.lua)
		{
			"gd",
			function()
				Snacks.picker.lsp_definitions()
			end,
			desc = "Go to definition",
		},
		{
			"grr",
			function()
				Snacks.picker.lsp_references()
			end,
			desc = "References",
		},
	},
}
