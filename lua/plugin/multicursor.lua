-- Multiple cursors: add cursors, then use Vim normally (i, A, c, d…) and every cursor follows.
-- Keys use Option (needs Rex Settings > Terminal > Keyboard > Option key = Alt):
--   Option-Shift-J / K    add a cursor below / above (3 Option-Shift-J adds 3)
--                         (lowercase Option-j / k are mini.move: move the line)
--   Option-n / p          add a cursor at the next / previous match of the word (or selection)
--   Option-s              skip the next match
--   Option-a              add cursors at all matches
--   Option-x              remove the main cursor (with several cursors)
--   Esc                   back to one cursor        Ctrl + click   add / remove a cursor
return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	event = "VeryLazy",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()

		local set = vim.keymap.set
		set({ "n", "x" }, "<M-J>", function()
			mc.lineAddCursor(1) -- a count (3 Option-Shift-J) adds that many
		end, { desc = "Add cursor below" })
		set({ "n", "x" }, "<M-K>", function()
			mc.lineAddCursor(-1) -- a count (3 Option-Shift-K) adds that many
		end, { desc = "Add cursor above" })
		set({ "n", "x" }, "<M-n>", function()
			mc.matchAddCursor(1)
		end, { desc = "Add cursor at next match" })
		set({ "n", "x" }, "<M-p>", function()
			mc.matchAddCursor(-1)
		end, { desc = "Add cursor at previous match" })
		set({ "n", "x" }, "<M-s>", function()
			mc.matchSkipCursor(1)
		end, { desc = "Skip next match" })
		set({ "n", "x" }, "<M-a>", mc.matchAllAddCursors, { desc = "Add cursors at all matches" })
		set("n", "<c-leftmouse>", mc.handleMouse, { desc = "Add/remove cursor" })
		set("n", "<c-leftdrag>", mc.handleMouseDrag, { desc = "Add cursors by dragging" })
		set("n", "<c-leftrelease>", mc.handleMouseRelease, { desc = "Finish adding cursors" })

		-- Only active while there are several cursors
		mc.addKeymapLayer(function(layer)
			layer({ "n", "x" }, "<M-x>", mc.deleteCursor, { desc = "Remove main cursor" })
			layer("n", "<esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end, { desc = "Back to one cursor" })
		end)
	end,
}
