-- TOML (Cargo.toml, pyproject.toml...): taplo checks and formats
return {
	filetypes = {
		toml = { tools = { "taplo" } },
	},
}
