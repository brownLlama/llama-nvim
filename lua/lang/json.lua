-- JSON: json-lsp (schemas, errors), Prettier formats, jsonlint checks plain JSON
-- prettierd keeps Prettier running in the background: ~130 ms per save instead of ~450 ms
local prettier = { "prettierd", "$FILENAME" }

return {
	filetypes = {
		json = { tools = { "json-lsp", "prettierd", "jsonlint" }, format = { prettier }, lint = { "jsonlint" } },
		jsonc = { tools = { "json-lsp", "prettierd" }, format = { prettier } }, -- jsonlint rejects comments
	},
}
