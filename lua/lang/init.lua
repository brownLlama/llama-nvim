-- Everything language-specific lives in lua/lang/: one file per language, or a folder (init.lua plus its
-- default rule files) when it needs more. lua/lsp/ only holds the generic machinery that reads them.
--
-- A language file returns (every field optional):
--   filetypes = {                       -- per Neovim filetype
--     <ft> = {
--       tools  = { "mason-package", ... }, -- offered for install when you open such a file
--       format = { step, ... },          -- run in order on save; each step is { "cmd", "arg"... } or
--                                        -- function(fname) returning one ("$FILENAME" is replaced).
--                                        -- No format: the language server formats instead.
--       lint   = { "linter", ... },      -- nvim-lint linters, run on open and save
--     },
--   },
--   servers    = { <name> = config },   -- language server settings (vim.lsp.config)
--   external   = { "server", ... },     -- servers installed outside Mason (rustup...), started directly
--   linters    = { <name> = fields },   -- overrides for nvim-lint's linter definitions
--   lint_roots = { "file", ... },       -- linter config files that mark the folder to lint from
local M = { filetypes = {}, servers = {}, external = {}, linters = {}, lint_roots = {} }

local dir = vim.fn.stdpath("config") .. "/lua/lang"
for name, kind in vim.fs.dir(dir) do
	local mod = (kind == "directory" and name) or (kind == "file" and name ~= "init.lua" and name:match("^(.+)%.lua$"))
	if mod then
		local lang = require("lang." .. mod)
		M.filetypes = vim.tbl_extend("error", M.filetypes, lang.filetypes or {})
		M.servers = vim.tbl_extend("error", M.servers, lang.servers or {})
		M.linters = vim.tbl_extend("error", M.linters, lang.linters or {})
		vim.list_extend(M.external, lang.external or {})
		vim.list_extend(M.lint_roots, lang.lint_roots or {})
	end
end

-- The settings for one filetype (empty when no language file covers it)
function M.get(ft)
	return M.filetypes[ft] or {}
end

return M
