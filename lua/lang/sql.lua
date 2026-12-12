-- SQL: sqlfluff lints and formats. The dialect comes from the project's .sqlfluff (`dialect = ...`)
local default_dialect = "ansi" -- when the project has no .sqlfluff with a dialect

local function dialect(fname)
	local cfg = vim.fs.find(".sqlfluff", { path = vim.fs.dirname(fname), upward = true })[1]
	for _, line in ipairs(cfg and vim.fn.readfile(cfg) or {}) do
		local found = line:match("^%s*dialect%s*=%s*([%w_]+)")
		if found then
			return found
		end
	end
	return default_dialect
end

return {
	filetypes = {
		sql = {
			tools = { "sqlfluff" },
			format = {
				function(fname)
					-- exit code 1 means some issues could not be fixed; the output is still valid
					return { "sqlfluff", "format", "--dialect=" .. dialect(fname), "-", ok_codes = { 0, 1 } }
				end,
			},
			lint = { "sqlfluff" },
		},
	},
	linters = {
		sqlfluff = {
			args = {
				"lint",
				"--format=json",
				function()
					return "--dialect=" .. dialect(vim.api.nvim_buf_get_name(0))
				end,
				"-",
			},
		},
	},
}
