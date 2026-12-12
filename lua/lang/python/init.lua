-- Python: ty (types) and Ruff (lint + format). The project's own Ruff config wins; otherwise the strict
-- defaults in ruff.toml next to this file.
local default_config = vim.fn.stdpath("config") .. "/lua/lang/python/ruff.toml"

local function ruff_args(fname)
	local dir = vim.fs.dirname(fname)
	local own = vim.fs.find({ "ruff.toml", ".ruff.toml" }, { path = dir, upward = true })[1]
	local pyproject = vim.fs.find("pyproject.toml", { path = dir, upward = true })[1]
	local in_pyproject = pyproject and table.concat(vim.fn.readfile(pyproject), "\n"):find("%[tool%.ruff") ~= nil
	local args = (own or in_pyproject) and {} or { "--config", default_config }
	return vim.list_extend(args, { "--stdin-filename", fname, "-" })
end

return {
	filetypes = {
		python = {
			tools = { "ty", "ruff" },
			format = {
				-- apply ruff's safe fixes (unused imports, import order, upgrades…), then format
				function(fname)
					return vim.list_extend({ "ruff", "check", "--fix", "--exit-zero" }, ruff_args(fname))
				end,
				function(fname)
					return vim.list_extend({ "ruff", "format" }, ruff_args(fname))
				end,
			},
		},
	},
	servers = {
		ruff = {
			init_options = {
				settings = { configuration = default_config, configurationPreference = "filesystemFirst" },
			},
		},
	},
}
