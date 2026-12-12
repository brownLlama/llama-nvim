-- General key bindings (Space keys are in plugin/which-key.lua; other plugin keys live in each plugin's file)
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- j / k move through wrapped lines one screen line at a time (arrow keys unchanged);
-- with a count (5j) they still jump real lines, matching the relative numbers
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (screen line)" })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (screen line)" })

-- Select the whole file (replaces Vim's Normal-mode Ctrl-a "increment number"; in Visual mode Ctrl-a still increments)
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Ctrl-y in the completion menu accepts the highlighted suggestion, or the first one if none is highlighted
map("i", "<C-y>", function()
	if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected == -1 then
		return "<C-n><C-y>"
	end
	return "<C-y>"
end, { expr = true, desc = "Accept completion (first if none selected)" })

-- Ctrl-Space opens the completion menu by hand (e.g. inside a comment, where it doesn't pop up by itself)
map("i", "<C-Space>", "<C-n>", { desc = "Open completion menu" })

-- :vc closes the current window (same as :close)
vim.api.nvim_create_user_command("Vc", "close", { desc = "Close window" })
vim.cmd("cnoreabbrev vc Vc")
