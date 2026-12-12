-- mini.nvim modules, one entry each, in alphabetical order
return {
	-- Better text objects: use after d / c / y / v, with i (inside) or a (around).
	--   a  argument     cia change one argument, daa delete it with its comma
	--   f  function call  dif delete what's inside print(…), daf the whole call
	--   q  any quotes   ciq change inside the nearest "…", '…' or `…`
	--   b  any bracket  cib change inside the nearest (…), […] or {…}
	--   ( [ { " ' t     as in Vim, but also work when the cursor is before them
	--   l               the previous one: cil( change inside the previous (…), dal" around the previous "…"
	{
		"nvim-mini/mini.ai",
		event = "VeryLazy",
		opts = {
			-- an / in stay Neovim's own: grow / shrink the selection by syntax node
			mappings = { around_next = "", inside_next = "" },
		},
	},

	-- Highlights other occurrences of the word under the cursor (colour set in theme.lua)
	{
		"nvim-mini/mini.cursorword",
		event = "VeryLazy",
		opts = {},
	},

	-- Git changes since the last commit, shown as colours on the line numbers
	-- (green added, yellow changed, red deleted).
	{
		"nvim-mini/mini.diff",
		event = "VeryLazy",
		opts = {
			mappings = {
				apply = "",
				reset = "",
				textobject = "",
				goto_first = "",
				goto_prev = "",
				goto_next = "",
				goto_last = "",
			},
		},
	},

	-- Icons coloured by the theme; also stands in for nvim-web-devicons (used by barbar, lualine)
	{
		"nvim-mini/mini.icons",
		lazy = true,
		opts = {},
		init = function()
			package.preload["nvim-web-devicons"] = function()
				require("mini.icons").mock_nvim_web_devicons()
				return package.loaded["nvim-web-devicons"]
			end
		end,
	},

	-- Move lines and selections with Alt (Option): needs Rex Settings > Terminal > Keyboard > Option key = Alt
	--   Alt-j / Alt-k    move the line (or selection) down / up
	--   Alt-h / Alt-l    move left / right: dedent / indent a line, shift a selection sideways
	{
		"nvim-mini/mini.move",
		event = "VeryLazy",
		opts = {},
	},

	-- Auto-closes brackets and quotes as you type: ( → (), " → "".
	-- Typing the closing one steps over it; Backspace in an empty pair deletes both.
	{
		"nvim-mini/mini.pairs",
		event = "InsertEnter",
		opts = {},
	},

	-- Code Folding with gS: Toggle the brackets under the cursor between one line and one item per line
	-- Works on (), [], {}: arguments, lists, dicts, tables, JSON. Also on a visual selection.
	{
		"nvim-mini/mini.splitjoin",
		event = "VeryLazy",
		opts = {},
	},

	-- Add / delete / replace surrounding brackets, quotes and tags
	--   sa{motion}{char}   add:      saiw)  word -> (word)     saiw"  word -> "word"
	--   sd{char}           delete:   sd"    "word" -> word
	--   sr{old}{new}       replace:  sr)]   (word) -> [word]   sr"'  "word" -> 'word'
	--   visual: select, then sa{char}
	-- ) ] } add no spaces, ( [ { add spaces: saiw( -> ( word ).  f = function call, t = tag
	{
		"nvim-mini/mini.surround",
		event = "VeryLazy",
		opts = {},
	},
}
