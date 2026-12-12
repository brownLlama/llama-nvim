-- Deleting no longer overwrites the clipboard; put y in front of a delete key to cut instead.
--   d, D, c, C, x, X   delete only (your clipboard keeps what you last copied)
--   ydd, ydiw, yD      cut (delete and keep the text, so p pastes it)
--   yciw, ycc, yC      cut and start typing
--   yx, yX             cut a character
--   visual: d / x      delete the selection;  yd  cut the selection
--   yy, yiw, y         copy as usual
local actions = {
	d = "Delete",
	D = "Delete to end of line",
	c = "Change",
	C = "Change to end of line",
	x = "Delete character",
	X = "Delete character before",
}

for key, action in pairs(actions) do
	vim.keymap.set({ "n", "x" }, key, '"_' .. key, { desc = action .. " (keeps clipboard)" })
	vim.keymap.set({ "n", "x" }, "y" .. key, key, { desc = "Cut: " .. action:lower() })
end
