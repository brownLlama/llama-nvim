-- Formats files on save with Mason's tools (or the language server), plus whitespace clean-up.
-- Each language's formatter steps are in its file in lua/lang/.
-- :Format to run it, :FormatToggle to turn format-on-save off/on.
local M = {}

-- Mason puts its tools here (see lsp/mason.lua); also used by linter.lua and treesitter.lua
local bin = vim.fn.stdpath("data") .. "/tools/bin/"
M.bin = bin

local function run(step, fname, input)
	local cmd = type(step) == "function" and step(fname) or step
	local args = { bin .. cmd[1] }
	for i = 2, #cmd do
		args[i] = cmd[i]:gsub("%$FILENAME", fname)
	end
	local res = vim.system(args, { stdin = input, text = true, cwd = vim.fs.dirname(fname) }):wait(5000)
	if not vim.tbl_contains(cmd.ok_codes or { 0 }, res.code) or res.stdout == "" then
		vim.notify(cmd[1] .. " failed:\n" .. (res.stderr or ""), vim.log.levels.WARN)
		return nil
	end
	return res.stdout
end

local function set_lines(buf, lines)
	if not vim.deep_equal(lines, vim.api.nvim_buf_get_lines(buf, 0, -1, false)) then
		local view = vim.fn.winsaveview()
		vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
		vim.fn.winrestview(view)
	end
end

-- Trailing spaces and blank lines at the end of the file (Markdown keeps trailing spaces: they mean a line break)
local function cleanup(buf)
	local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
	if vim.bo[buf].filetype ~= "markdown" then
		for i, line in ipairs(lines) do
			lines[i] = line:gsub("%s+$", "")
		end
	end
	while #lines > 1 and lines[#lines] == "" do
		table.remove(lines)
	end
	set_lines(buf, lines)
end

function M.format(buf)
	buf = (buf and buf ~= 0) and buf or vim.api.nvim_get_current_buf()
	local fname = vim.api.nvim_buf_get_name(buf)
	local steps = require("lang").get(vim.bo[buf].filetype).format -- from lua/lang/
	local first = steps and steps[1]
	local first_cmd = type(first) == "function" and first(fname) or first

	if first_cmd and vim.fn.executable(bin .. first_cmd[1]) == 1 then
		local text = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n") .. "\n"
		for _, step in ipairs(steps) do
			text = run(step, fname, text)
			if not text then
				return
			end
		end
		set_lines(buf, vim.split(text:gsub("\n$", ""), "\n", { plain = true }))
	elseif #vim.lsp.get_clients({ bufnr = buf, method = "textDocument/formatting" }) > 0 then
		vim.lsp.buf.format({ bufnr = buf, timeout_ms = 3000 })
	end
	cleanup(buf)
end

vim.g.format_on_save = true

vim.api.nvim_create_autocmd("BufWritePre", {
	callback = function(ev)
		if vim.g.format_on_save then
			M.format(ev.buf)
		end
	end,
})

vim.api.nvim_create_user_command("Format", function()
	M.format()
end, {})
vim.api.nvim_create_user_command("FormatToggle", function()
	vim.g.format_on_save = not vim.g.format_on_save
	vim.notify("Format on save: " .. (vim.g.format_on_save and "on" or "off"))
end, {})

return M
