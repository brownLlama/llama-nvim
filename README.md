# llama-nvim

My personal Neovim config: Nord-themed, built on [lazy.nvim](https://github.com/folke/lazy.nvim), with
language servers, formatters and linters set up per language in one place.

## Features

- **Nord theme** with tweaked colours for git signs, search, completion menu and the dashboard
- **Language support out of the box** — open a file and it offers to install the missing tools through
  Mason. Python, Rust, Lua, SQL, Terraform, Docker / Compose, YAML, JSON, TOML and Markdown are set up
- **Format on save** using each language's formatter (or the language server), plus trailing-whitespace
  clean-up. `:FormatToggle` turns it off
- **Linting** with nvim-lint (ruff, clippy, sqlfluff, hadolint, yamllint, jsonlint…)
- **Strict defaults that step aside** — Ruff and Clippy use strict rules only when the project has no
  config of its own
- **Tree-sitter highlighting** that builds a language's parser the first time you open a file in it
- **Built-in completion** (no completion plugin): LSP results first, then words from open buffers
- **Deleting doesn't overwrite the clipboard** — `d`, `c`, `x` only delete; prefix with `y` to cut
- **Pickers, file explorer, lazygit, notifications and dashboard** from snacks.nvim
- **which-key** popups: press `Space` and pause to see every key

## Requirements

- **Neovim 0.12+**
- `git`, `ripgrep` and `fd` (for search and the pickers)
- A [Nerd Font](https://www.nerdfonts.com/) in your terminal (icons)
- A C compiler (to build tree-sitter parsers)
- Optional: [`lazygit`](https://github.com/jesseduffield/lazygit) for the git UI, and
  `rustup component add rust-analyzer clippy rustfmt` for Rust

On macOS:

```sh
brew install neovim git ripgrep fd lazygit
```

## Install

Back up any existing config first, then clone into `~/.config/nvim`:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
git clone https://github.com/brownLlama/llama-nvim.git ~/.config/nvim
nvim
```

lazy.nvim installs itself and every plugin on first launch. Language tools are offered for install
the first time you open a file of that type (or run `:LspInstall`). Mason keeps them in Neovim's
data folder, so nothing is installed system-wide.

## Layout

```
init.lua              entry point: leader key, settings, plugin list
lua/
  options.lua         editor settings
  keymaps.lua         general key bindings
  autocmds.lua        things that happen automatically
  yank.lua            delete-without-copying behaviour
  theme.lua           Nord theme and colour tweaks
  plugin/             one file per plugin
  lsp/                generic machinery: LSP, Mason, formatting, linting, tree-sitter
  lang/               one file (or folder) per language: its servers, formatters and linters
```

### Adding a language

Create `lua/lang/<language>.lua`. It is picked up automatically:

```lua
return {
	filetypes = {
		go = {
			tools = { "gopls", "goimports" },                 -- Mason packages offered on open
			format = { { "goimports", "-srcdir", "$FILENAME" } }, -- run on save, in order
			lint = {},                                         -- nvim-lint linters
		},
	},
	servers = { gopls = { settings = {} } },                 -- language server settings
}
```

See the comment at the top of [`lua/lang/init.lua`](lua/lang/init.lua) for every field.

## Key bindings

The leader key is `Space`. The full list, grouped by task, is in [KEYBINDINGS.md](KEYBINDINGS.md).

A few to start with:

| Keys | What it does |
|---|---|
| `Space` (pause) | Show all leader keys |
| `Space t u` | Undo history picker |
| `ydd` / `yiw` | Cut a line / word (plain `d` doesn't touch the clipboard) |
| `Ctrl-Space` | Open the completion menu |
| `:Format` / `:FormatToggle` | Format now / turn format-on-save off or on |
| `:LspInstall` | Install the tools for the current file type |

## Plugins

[lazy.nvim](https://github.com/folke/lazy.nvim) ·
[nord.nvim](https://github.com/gbprod/nord.nvim) ·
[snacks.nvim](https://github.com/folke/snacks.nvim) ·
[mini.nvim](https://github.com/nvim-mini/mini.nvim) (ai, cursorword, diff, icons, move, pairs, splitjoin, surround) ·
[barbar.nvim](https://github.com/romgrk/barbar.nvim) ·
[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) ·
[which-key.nvim](https://github.com/folke/which-key.nvim) ·
[noice.nvim](https://github.com/folke/noice.nvim) ·
[flash.nvim](https://github.com/folke/flash.nvim) ·
[grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) ·
[multicursor.nvim](https://github.com/jake-stewart/multicursor.nvim) ·
[render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) ·
[live-preview.nvim](https://github.com/brianhuster/live-preview.nvim) ·
[mason.nvim](https://github.com/mason-org/mason.nvim) ·
[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) ·
[nvim-lint](https://github.com/mfussenegger/nvim-lint) ·
[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)

Plugin versions are pinned in `lazy-lock.json`; `:Lazy update` moves them forward.
