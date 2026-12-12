-- YAML: yaml-language-server (schemas, formatting) and yamllint
return {
	filetypes = {
		yaml = { tools = { "yaml-language-server", "yamllint" }, lint = { "yamllint" } },
	},
	lint_roots = { ".yamllint", ".yamllint.yaml", ".yamllint.yml" },
}
