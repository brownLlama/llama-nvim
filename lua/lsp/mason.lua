-- Mason: installs language servers, linters and formatters into Neovim's own folder (:Mason)
return {
	"mason-org/mason.nvim",
	opts = { install_root_dir = vim.fn.stdpath("data") .. "/tools" },
}
