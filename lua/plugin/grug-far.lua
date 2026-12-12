-- Project-wide search and replace in a panel: Space r (key in which-key.lua) or :GrugFar
-- Uses the laptop's ripgrep (Homebrew): Mason has no ripgrep package
return {
	"MagicDuck/grug-far.nvim",
	cmd = { "GrugFar", "GrugFarWithin" },
	opts = { headerMaxWidth = 80 },
}
