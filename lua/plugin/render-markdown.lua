-- Renders Markdown nicely inside Neovim (headings, tables, checkboxes, code); raw text in insert mode
return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
	opts = {},
}
