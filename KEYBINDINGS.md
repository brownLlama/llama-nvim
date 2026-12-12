# Neovim key bindings

Everything this config adds or changes, grouped by what you want to do.
Built-in Neovim keys are listed where they matter for these features.

**How to read the keys**

| Written as | Press |
|---|---|
| `Space` | The leader key. Press `Space`, let go, then the next key(s) |
| `Ctrl-x` | Hold `Ctrl`, press `x` |
| `Option-x` | Hold `Option`, press `x` (needs the Rex setting below) |
| `Option-Shift-J` | Hold `Option` and `Shift`, press `j` |
| `3j` | Type a number first to repeat or extend (here: 3 lines down) |

> **Rex setting needed for all `Option` keys:** Rex → Settings → Terminal → Keyboard →
> **Option key = Alt**. Without it, macOS types special characters (`∆`, `˚`) instead.

> **Forgot a key?** Press `Space` (or `g`, `s`, `y`, `[`, `]`) and **pause** — a popup
> (which-key) lists everything that can follow. You can also search all keys with the
> keymap picker: `:lua Snacks.picker.keymaps()`.

---

## 1. Everyday editing

| Keys | Mode | What it does |
|---|---|---|
| `Esc` | Normal | Clears search highlights. With several cursors: back to one cursor |
| `j` / `k` | Normal, Visual | Move down / up **one screen line**, so long wrapped lines are walked through row by row. With a count (`5j`) they jump **real** lines, matching the relative line numbers |
| `↓` / `↑` (arrow keys) | Normal | Move by **real** lines (skip over the wrapped rows) |
| `Ctrl-a` | Normal | Select the whole file (in Visual mode `Ctrl-a` still increments numbers) |
| `gcc` | Normal | Comment / uncomment the current line (built-in) |
| `gc` + motion | Normal, Visual | Comment / uncomment lines, e.g. `gcap` a paragraph, or select lines and press `gc` |
| `u` / `Ctrl-r` | Normal | Undo / redo (undo history survives restarts) |
| `Space t u` | Normal | **Undo history** picker: browse every past version of the file and jump back |

---

## 2. Delete, cut, copy and paste

Deleting **no longer overwrites what you copied**. To keep deleted text (a "cut"),
put `y` in front of the delete key.

| Keys | Mode | What it does |
|---|---|---|
| `d`, `dd`, `dw`, `diw`… | Normal, Visual | **Delete** only — your clipboard keeps what you last copied |
| `D` | Normal | Delete to end of line (clipboard untouched) |
| `c`, `cc`, `ciw`… / `C` | Normal, Visual | **Change** (delete and start typing), clipboard untouched |
| `x` / `X` | Normal, Visual | Delete the character under / before the cursor, clipboard untouched |
| `y` + any of the above | Normal, Visual | **Cut** instead: `ydd` cut a line, `ydiw` cut a word, `yciw` cut a word and start typing, `yx` cut a character, `yD` cut to end of line |
| `yy`, `yiw`, `y` + motion | Normal, Visual | **Copy** as usual (copied text flashes orange) |
| `p` / `P` | Normal | Paste after / before the cursor |
| `"2p`, `"3p`… | Normal | Paste an older copy/cut |

Everything goes to the **system clipboard**, so you can paste into other apps.
In Visual mode, pressing `y` waits 0.3 s to see whether you meant `yd` (cut).

---

## 3. Jumping around

| Keys | Mode | What it does |
|---|---|---|
| `f` + letters + label | Normal, Visual, after an operator | **Jump anywhere on screen** (flash): press `f`, type the first letters of where you want to go, then press the highlighted label. If only one match is left you jump straight there. Works across splits, and after `d`/`c`/`y` (e.g. `df` + `pri` + label deletes up to and including `price`) |
| `F` / `t` / `T` + char | Normal | Vim's built-in: find the character backwards / jump just before / just after it (current line) |
| `;` / `,` | Normal | Repeat the last `t`/`T`/`F` forwards / backwards |
| `gd` | Normal | **Go to definition** (opens a picker if there are several) |
| `grr` | Normal | **List all references** to the symbol under the cursor in a picker |
| `gri` / `grt` | Normal | Go to implementation / type definition (built-in) |
| `gO` | Normal | List the symbols (functions, classes…) in this file (built-in) |
| `Ctrl-o` / `Ctrl-i` | Normal | Jump back / forward through the places you've been (works across files) |
| `%` | Normal | Jump to the matching bracket |

---

## 4. Files, buffers and windows

### Open files
| Keys | What it does |
|---|---|
| `Space e` | **File explorer** sidebar (right side). Closes when you open a file |
| `Space f f` | **Find files** by name (often-used files rank first) |
| `Space f g` | **Find text** across the project, live as you type |
| `Space f w` | Find the **word under the cursor** (or the selected text) across the project |
| `Space f b` | Find among **open buffers** |
| `Space f d` | List all **errors / warnings** and jump to one |

**Inside any finder:** type to filter · `Enter` open · `Ctrl-v` / `Ctrl-s` open in a
vertical / horizontal split · `Ctrl-n` / `Ctrl-p` or arrows move (`Ctrl-j`/`k` are taken by Rex) · `Esc` close.

**Inside the explorer** (`Space e`):

| Keys | What it does |
|---|---|
| `Enter` / `l` | Open file / expand folder |
| `h` / `Backspace` | Collapse folder / go up one folder |
| `a` | Add a file (end the name with `/` for a folder) |
| `d` · `r` · `c` · `m` · `p` | Delete · rename · copy · move · paste |
| `o` | Open with the Mac's default app |
| `H` / `I` | Show / hide hidden files / git-ignored files |
| `P` | Toggle preview |
| `Z` | Collapse all folders |
| `]g` / `[g` | Next / previous file with git changes |
| `?` | Show all explorer keys |

### Buffers (the tabs at the top)
| Keys | What it does |
|---|---|
| `Shift-l` / `Shift-h` | Next / previous buffer |
| `Space x` | Close all buffers except the current one |

The tab bar shows the file icon, errors/warnings per file, and `●` for unsaved changes.

### Windows (splits)
| Keys | What it does |
|---|---|
| `Space v` | Vertical split: previous buffer on the left, current one on the right |
| `:vc` | Close the current window (same as `:close`) |
| `Ctrl-w h/j/k/l` | Move to the split on the left / below / above / right (built-in; `Ctrl-h/j/k/l` alone switch **Rex panes**) |
| `q` | Close help, quickfix and other info windows |

---

## 5. Search and replace

| Keys | What it does |
|---|---|
| `/text` + `Enter`, then `n` / `N` | Search in the current file; next / previous match |
| `*` / `#` | Search the word under the cursor forwards / backwards |
| `:%s/old/new/g` | Replace in the current file (preview shown live while typing) |
| `Space r` | **Project-wide search & replace** panel, pre-filtered to the current file type (e.g. `*.py`) |

**Inside the search & replace panel** (`Space r`):

| Keys | What it does |
|---|---|
| Type in **Search** / **Replace** | Results appear live, grouped by file |
| **Files Filter** / **Flags** | Limit to paths (`*.py`, `src/**`) / ripgrep flags (`--ignore-case`) |
| `Space r` | **Replace all** |
| Edit or delete result lines, then `Space s` | Write your edits of the result lines back into the files |
| `Enter` / `Space o` | Go to the match / open it next to the panel |
| `Space t` | Search history |
| `Space q` | Send results to the quickfix list |
| `Space c` | Close the panel |
| `g?` | Show all panel keys |

---

## 6. Code: language servers and errors

| Keys | Mode | What it does |
|---|---|---|
| `K` | Normal | Show documentation / type info for what's under the cursor |
| `Ctrl-s` | Insert | Show the function's parameters while typing its arguments |
| `grn` | Normal | **Rename** the symbol everywhere (a small box asks for the new name) |
| `gra` | Normal, Visual | **Code actions / quick fixes** |
| `]d` / `[d` | Normal | Next / previous error or warning (the message pops up) |
| `]D` / `[D` | Normal | Last / first error or warning in the file |
| `Ctrl-w d` | Normal | Show the error/warning under the cursor |
| `Space f d` | Normal | All errors/warnings in a finder |
| `Space t d` | Normal | Turn error/warning display on / off |
| `an` / `in` | Visual, after an operator | **Grow / shrink the selection by code structure**: press `v`, then `an` repeatedly to select the expression → statement → block → function |

Error signs in the left column: `` error · `󰈸` warning · `󰋽` info · `` hint. Only errors are underlined.

---

## 7. Completion and snippets

The completion menu opens **by itself when you pause typing** for a moment (language-server
suggestions, or words from open files where there is no language server), so it stays out of the way while you type
fluently. It never pops up by itself in comments or strings (any language), in search boxes,
or while you have several cursors; press `Ctrl-Space` to open it there anyway.

| Keys | Mode | What it does |
|---|---|---|
| `Ctrl-Space` | Insert | Open the completion menu by hand |
| `Ctrl-n` / `Ctrl-p` | Insert | Next / previous suggestion |
| `Ctrl-y` | Insert | **Accept** the highlighted suggestion, or the first one if none is highlighted (also adds imports and fills in snippets) |
| `Ctrl-e` | Insert | Close the menu |
| `Tab` / `Shift-Tab` | Insert | Jump to the next / previous field of a filled-in snippet |

**Automatic pairs:** typing `(` `[` `{` `"` `'` `` ` `` adds the closing one; typing the
closing one steps over it; `Backspace` in an empty pair deletes both; `Enter` between
`{}` puts the closing bracket on its own line.

---

## 8. Text objects, surround and split/join

### Text objects — use after `d` / `c` / `y` / `v`, with `i` (inside) or `a` (around)

| Keys | Selects | Example |
|---|---|---|
| `iw` / `aw` | A word | `ciw` change a word |
| `ia` / `aa` | A function **argument** | `cia` change one argument, `daa` delete it **with its comma** |
| `if` / `af` | A function **call** | `dif` empty `print(…)`, `daf` delete the whole call |
| `iq` / `aq` | The nearest **quotes** of any kind | `ciq` change inside `"…"`, `'…'` or `` `…` `` |
| `ib` / `ab` | The nearest **bracket** of any kind | `cib` change inside `(…)`, `[…]` or `{…}` |
| `i(` `i[` `i{` `i"` `i'` `it` | That specific pair / an HTML tag | Work even when the cursor is **before** them on the line |
| `il(`, `al"`… | The **previous** one | `cil(` change inside the previous `(…)` |

### Surround

| Keys | What it does | Example |
|---|---|---|
| `sa` + motion + char | **Add** around | `saiw)` → `(word)`, `saiw"` → `"word"`, `saiw(` → `( word )` |
| `sa` + char (Visual) | Add around the selection | select `a + b`, `sa)` → `(a + b)` |
| `sd` + char | **Delete** around | `sd"` → `"word"` becomes `word` |
| `sr` + old + new | **Replace** | `sr)]` → `(word)` becomes `[word]` |
| `saiwf` + name + `Enter` | Wrap in a function call | `print` → `print(word)` |
| `saiwt` + tag + `Enter` | Wrap in an HTML tag | `b` → `<b>word</b>` |

`)` `]` `}` add no spaces, `(` `[` `{` add spaces. Plain `s` (delete a character and
type) still works after a 0.3 s pause; `cl` does the same instantly.

### Split / join

| Keys | What it does |
|---|---|
| `gS` | Toggle the brackets under the cursor between **one line** and **one item per line** — arguments, lists, dicts, Lua tables, JSON |

---

## 9. Multiple cursors

Add cursors, then use Vim as normal (`i`, `A`, `c`, `d`, text objects, surround…) —
every cursor does the same. Typed text appears on all lines when you press `Esc`.

| Keys | What it does |
|---|---|
| `Option-Shift-J` / `Option-Shift-K` | Add a cursor on the line **below / above** |
| `3` `Option-Shift-J` | Add 3 cursors below at once |
| `Option-n` / `Option-p` | Add a cursor at the **next / previous match** of the word (or selection) |
| `Option-s` | **Skip** the next match |
| `Option-a` | Add cursors at **all** matches |
| `Option-x` | Remove the main cursor (only while you have several) |
| `Ctrl` + click | Add / remove a cursor with the mouse |
| `Esc` | Back to one cursor |

**Examples**
- Same text at the start of 4 lines: `3` `Option-Shift-J`, then `I` + text + `Esc`.
- Rename a word in several places: on the word, `Option-n` `Option-n`, `Option-s` to skip
  one, then `ciw` + new name + `Esc`.

---

## 10. Moving lines

| Keys | Mode | What it does |
|---|---|---|
| `Option-j` / `Option-k` | Normal, Visual | Move the line (or selection) **down / up**, re-indenting as it goes |
| `Option-h` / `Option-l` | Normal, Visual | Move **left / right**: dedent / indent a line, shift a selection sideways |

(`Option-Shift-J` / `K` — with Shift — **add cursors** instead, see section 9.)

---

## 11. Git

| Keys | What it does |
|---|---|
| `Space g g` | Open **lazygit** in a floating window (`q` closes it) |
| `Space g f` | lazygit: history of the current file |
| `Space g l` | lazygit: project log |
| `Space g b` | Show who last changed the current line (git blame) |

Changed lines are coloured on the **line numbers**: green added, yellow changed,
red deleted. The status line shows the branch and the change counts (`+3 ~1 -2`).

---

## 12. Markdown

| Keys / command | What it does |
|---|---|
| *(automatic)* | Markdown is rendered inside Neovim (headings, tables, checkboxes, code); raw text in Insert mode and on the cursor line |
| `:RenderMarkdown toggle` | Turn in-editor rendering off / on |
| `Space m` | **Preview in the browser**, updating live as you type |
| `:LivePreview close` | Stop the browser preview |

---

## 13. Toggles, notifications and help

| Keys | What it does |
|---|---|
| `Space t i` | Indent guides on / off |
| `Space t d` | Errors/warnings display on / off |
| `Space t u` | Undo history |
| `Space n h` | Notification history |
| `Space n d` | Dismiss notifications |
| `Space n m` | Message history (noice: everything Neovim has printed) |
| `Space n l` | Show the last message again (noice) |
| `Space` (pause) | Show all `Space` keys |

---

## 14. Commands

| Command | What it does |
|---|---|
| `:Format` | Format the current file now |
| `:FormatToggle` | Turn format-on-save off / on |
| `:LspInstall` | Offer to install the language tools for the current file type |
| `:Mason` | Browse / install / update / remove language servers, linters, formatters |
| `:Lazy` | Plugin manager: update, clean, profile startup |
| `:TSUpdate` | Update tree-sitter syntax parsers |
| `:GrugFar` | Search & replace panel (same as `Space r`, without the file filter) |
| `:LivePreview start` / `close` | Browser preview of the current Markdown file |
| `:checkhealth` | Check that everything is set up correctly |

---

## 15. Things that happen automatically

| When | What happens |
|---|---|
| You save (`:w`) | The file is **formatted** (Python: Ruff's safe fixes — unused imports removed, imports sorted, code modernised — then formatted; Rust: rustfmt; also Lua, JSON, SQL, Terraform, TOML, YAML), trailing spaces and extra blank lines at the end are removed, and **linters** run. Python uses strict Ruff rules (`lua/lang/python/ruff.toml`) unless the project has its own Ruff config; Rust uses strict clippy lints (`lua/lang/rust/`) unless `Cargo.toml` has its own `[lints]`. Each language's tools, formatters and linters are set in its file in `lua/lang/` |
| You switch buffer or leave Neovim (another Rex pane / app) | Changed files are **auto-saved** — with the same formatting and linting |
| You open a file for a new language | You're asked whether to install its language tools; its syntax parser is built automatically |
| You open a file again | The cursor goes back to where you left it |
| A file changes outside Neovim | It's reloaded when you come back to it |
| You save into a folder that doesn't exist | The folder is created |
| You copy text | It flashes orange |
| The cursor rests on a word | Other occurrences get a grey background |
| The Rex pane is resized | Splits are evened out |
