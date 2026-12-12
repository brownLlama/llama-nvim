-- Editor settings: line numbers, indentation, clipboard, search, completion popup
vim.opt.number = true
vim.opt.relativenumber = true

vim.g.markdown_recommended_style = 0
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.breakindent = true
vim.opt.linebreak = true

vim.opt.clipboard = "unnamedplus"
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.confirm = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split"
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.fillchars:append({ eob = " " })
vim.opt.scrolloff = 18
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- Completion menu: LSP items first, then words from open buffers. Neovim's own pop-up-while-typing
-- stays off; autocmds.lua opens the menu when you pause typing instead (and not in comments/strings)
vim.opt.autocomplete = false
vim.opt.complete = "o,.^10,w^5,b^5"
vim.opt.completeopt = { "menuone", "noselect", "fuzzy" } -- no docs window beside the menu
-- Size and border for Neovim's own menu (noice draws it while enabled; see plugin/noice.lua)
vim.opt.pumheight = 8 -- at most 8 suggestions at a time
vim.opt.pummaxwidth = 40 -- longer names are cut off
vim.opt.pumborder = "rounded"
vim.opt.shortmess:append("c")

vim.filetype.add({
	pattern = {
		["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
		["compose.*%.ya?ml"] = "yaml.docker-compose",
	},
})
