-- Docker: Dockerfiles (hadolint) and docker-compose files (yamllint)
return {
	filetypes = {
		dockerfile = { tools = { "dockerfile-language-server", "hadolint" }, lint = { "hadolint" } },
		["yaml.docker-compose"] = {
			tools = { "docker-compose-language-service", "yaml-language-server", "yamllint" },
			lint = { "yamllint" },
		},
	},
	lint_roots = { ".hadolint.yaml" },
}
