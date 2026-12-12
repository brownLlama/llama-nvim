-- Lua (this config): lua_ls knows Neovim's API; StyLua formats
return {
	filetypes = {
		lua = {
			tools = { "lua-language-server", "stylua" },
			format = { { "stylua", "--stdin-filepath", "$FILENAME", "-" } },
		},
	},
	servers = {
		lua_ls = {
			settings = {
				Lua = {
					runtime = { version = "LuaJIT" },
					workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
				},
			},
		},
	},
}
