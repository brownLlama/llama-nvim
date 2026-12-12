-- Runs linters that aren't language servers via nvim-lint (hadolint, sqlfluff, yamllint, jsonlint...).
-- Which linters each filetype uses, and any changes to their arguments: lua/lang/
return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")
		local lang = require("lang")
		local bin = require("lsp.format").bin

		for ft, spec in pairs(lang.filetypes) do
			if spec.lint then
				lint.linters_by_ft[ft] = spec.lint
				for _, name in ipairs(spec.lint) do
					lint.linters[name].cmd = bin .. name -- Mason's copy
				end
			end
		end
		for name, fields in pairs(lang.linters) do
			for key, value in pairs(fields) do
				lint.linters[name][key] = value
			end
		end

		-- Linter configs (.yamllint, .hadolint.yaml…) are found from the project root
		local roots = vim.list_extend(vim.list_slice(lang.lint_roots), { ".git" })

		vim.api.nvim_create_autocmd({ "FileType", "BufWritePost" }, {
			callback = function(ev)
				local names = vim.tbl_filter(function(n)
					return vim.fn.executable(lint.linters[n].cmd) == 1
				end, lint.linters_by_ft[vim.bo[ev.buf].filetype] or {})
				if #names > 0 then
					local fname = vim.api.nvim_buf_get_name(ev.buf)
					lint.try_lint(names, { cwd = vim.fs.root(fname, roots) or vim.fs.dirname(fname) })
				end
			end,
		})
	end,
}
