-- Tree-sitter syntax highlighting; builds a language's parser the first time you open a file in it
local function with_cli(cb)
	local cli = require("lsp.format").bin .. "tree-sitter"
	if vim.fn.executable(cli) == 1 then
		return cb()
	end
	local registry = require("mason-registry")
	registry.refresh(function()
		local pkg = registry.get_package("tree-sitter-cli")
		if not pkg:is_installing() then
			pkg:install(
				{},
				vim.schedule_wrap(function(ok)
					if ok then
						cb()
					end
				end)
			)
		end
	end)
end

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	dependencies = { "mason-org/mason.nvim" },
	config = function()
		local ts = require("nvim-treesitter")
		local installing = {}
		vim.treesitter.language.register("yaml", "yaml.docker-compose")

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(ev)
				local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
				if
					vim.tbl_contains(ts.get_installed("parsers"), lang)
					or not vim.tbl_contains(ts.get_available(), lang)
				then
					pcall(vim.treesitter.start, ev.buf)
					return -- returning true would delete this autocmd
				end
				if installing[lang] then
					return
				end
				installing[lang] = true
				with_cli(function()
					ts.install(lang):await(vim.schedule_wrap(function(err)
						installing[lang] = nil
						if not err and vim.api.nvim_buf_is_loaded(ev.buf) then
							pcall(vim.treesitter.start, ev.buf)
						end
					end))
				end)
			end,
		})
	end,
}
