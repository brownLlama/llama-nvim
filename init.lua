-- Entry point: leader key, settings, plugin manager (lazy.nvim) and the list of plugins
vim.loader.enable() -- cache compiled Lua modules for faster startup

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")
require("autocmds")
require("yank")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	require("theme"),
	require("plugin.mini"),
	require("plugin.snacks"),
	require("plugin.barbar"),
	require("plugin.grug-far"),
	require("plugin.flash"),
	require("plugin.lualine"),
	require("plugin.render-markdown"),
	require("plugin.live-preview"),
	require("plugin.multicursor"),
	require("plugin.which-key"),
	require("plugin.noice"),
	-- require("plugin.pets"),
	require("lsp.mason"),
	require("lsp.lsp"),
	require("lsp.treesitter"),
	require("lsp.linter"),
}, {
	rocks = { enabled = false },
	change_detection = { notify = false },
	performance = {
		rtp = { disabled_plugins = { "gzip", "netrwPlugin", "tarPlugin", "tohtml", "tutor", "zipPlugin" } },
	},
})

require("lsp.format")
