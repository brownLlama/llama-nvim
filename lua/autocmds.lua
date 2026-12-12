-- Automatic actions: auto-save, yank highlight, completion rules, and small quality-of-life helpers
local function multiple_cursors()
	local mc = package.loaded["multicursor-nvim"]
	return mc ~= nil and mc.numCursors() > 1
end

-- Is the text just typed inside a comment or a string? Works in any language: uses the
-- treesitter highlighting when the file has it, otherwise Vim's syntax highlighting
local function in_comment_or_string()
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row, col = row - 1, math.max(col - 1, 0)
	if vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] then
		for _, cap in ipairs(vim.treesitter.get_captures_at_pos(0, row, col)) do
			if cap.capture:match("^comment") or cap.capture:match("^string") then
				return true
			end
		end
		return false
	end
	for _, id in ipairs(vim.fn.synstack(row + 1, col + 1)) do
		local name = vim.fn.synIDattr(vim.fn.synIDtrans(id), "name")
		if name == "Comment" or name == "String" then
			return true
		end
	end
	return false
end

-- Completion menu pops up only once you pause typing (not while typing words fluently),
-- and never by itself in comments/strings; Ctrl-Space opens it by hand anywhere (keymaps.lua)
local pause_ms = 300
local timer = assert(vim.uv.new_timer())

local function may_autocomplete()
	return vim.fn.mode() == "i"
		and vim.fn.pumvisible() == 0
		and vim.bo.buftype == "" -- regular files only; not prompts like the snacks file finder
		and not multiple_cursors() -- the popup interferes with typing on every cursor
		and vim.api.nvim_get_current_line():sub(1, vim.fn.col(".") - 1):match("[%w_.]$") ~= nil
		and not in_comment_or_string()
end

vim.api.nvim_create_autocmd("TextChangedI", {
	callback = function()
		-- a menu that is already open closes when the cursor moves into a comment or string
		if vim.fn.pumvisible() == 1 and in_comment_or_string() then
			vim.api.nvim_feedkeys(vim.keycode("<C-e>"), "n", false)
		end
		local buf, tick = vim.api.nvim_get_current_buf(), vim.b.changedtick
		timer:stop()
		timer:start(
			pause_ms,
			0,
			vim.schedule_wrap(function()
				-- still the same text as when the pause started, i.e. nothing typed since
				if
					vim.api.nvim_get_current_buf() == buf
					and vim.b.changedtick == tick
					and vim.b.completion_done_tick ~= tick
					and may_autocomplete()
				then
					-- ask the language server directly so its best-match-first order is kept;
					-- files without one get words from open buffers (Ctrl-n)
					if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/completion" }) > 0 then
						vim.lsp.completion.get()
					else
						vim.api.nvim_feedkeys(vim.keycode("<C-n>"), "n", false)
					end
				end
			end)
		)
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	callback = function()
		timer:stop()
	end,
})

-- After accepting (Ctrl-y) or closing (Ctrl-e) the menu, don't reopen it until you type again
vim.api.nvim_create_autocmd("CompleteDone", {
	callback = function()
		vim.schedule(function()
			vim.b.completion_done_tick = vim.b.changedtick
		end)
	end,
})

local yank_ms = 300

-- mini.cursorword's highlight is drawn on top of the yank flash, so pause it while flashing
local function cursorword_paused(buf, paused)
	vim.b[buf].minicursorword_disable = paused or nil
	pcall(vim.api.nvim_exec_autocmds, "CursorMoved", { group = "MiniCursorword", buffer = buf })
end

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function(ev)
		cursorword_paused(ev.buf, true)
		vim.hl.on_yank({ higroup = "YankHighlight", timeout = yank_ms })
		vim.defer_fn(function()
			if vim.api.nvim_buf_is_valid(ev.buf) then
				cursorword_paused(ev.buf, false)
			end
		end, yank_ms)
	end,
})

-- Auto-save when leaving a buffer or switching away from Neovim; formats and lints like :w
local function autosave(buf)
	local bo = vim.bo[buf]
	if
		bo.modified
		and bo.buftype == ""
		and bo.modifiable
		and not bo.readonly
		and vim.api.nvim_buf_get_name(buf) ~= ""
	then
		vim.api.nvim_buf_call(buf, function()
			vim.cmd("silent! update")
		end)
	end
end

vim.api.nvim_create_autocmd("BufLeave", {
	nested = true, -- let the save run format-on-save and linters
	callback = function(ev)
		autosave(ev.buf)
	end,
})

vim.api.nvim_create_autocmd("FocusLost", {
	nested = true, -- let the save run format-on-save and linters
	callback = function()
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.api.nvim_buf_is_loaded(buf) then
				autosave(buf)
			end
		end
	end,
})

-- Saving into a folder that doesn't exist yet creates it
vim.api.nvim_create_autocmd("BufWritePre", {
	callback = function(ev)
		if vim.bo[ev.buf].buftype == "" and not ev.match:match("^%w+://") then
			vim.fn.mkdir(vim.fs.dirname(vim.fn.fnamemodify(ev.match, ":p")), "p")
		end
	end,
})

-- Reopening a file puts the cursor back where you left it
vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if
			mark[1] > 0
			and mark[1] <= vim.api.nvim_buf_line_count(ev.buf)
			and vim.bo[ev.buf].filetype ~= "gitcommit"
		then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Files changed outside Neovim (git, terminal tools) are reloaded when you come back
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
	callback = function()
		if vim.bo.buftype == "" then
			vim.cmd("silent! checktime")
		end
	end,
})

-- Splits stay evenly sized when the terminal / Rex pane is resized
vim.api.nvim_create_autocmd("VimResized", {
	command = "tabdo wincmd =",
})

-- q closes help, quickfix and similar info windows
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "help", "qf", "man", "checkhealth", "lspinfo" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = ev.buf, desc = "Close window" })
	end,
})
