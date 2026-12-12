-- Jump anywhere on screen: press f, type the start of the target, then its label (works with d/c/y)
return {
	"folke/flash.nvim",
	opts = {
		jump = { autojump = true },
		modes = { char = { enabled = false } },
	},
	keys = {
		{
			"f",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump()
			end,
			desc = "Flash jump",
		},
	},
}
