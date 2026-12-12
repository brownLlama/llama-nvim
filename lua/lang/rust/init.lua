-- Rust: rust-analyzer, rustfmt, clippy and rustc all come from rustup, not Mason, so they match the
-- project's toolchain (`rustup component add rust-analyzer clippy rustfmt`).
-- rust-analyzer runs clippy on save (compiler errors + lints) and formats with rustfmt, using the
-- project's edition and rustfmt.toml. rustfmt's defaults are the official style guide: no fallback config.

-- Strict clippy defaults, used only when the project sets no lints of its own
-- ([lints] / [workspace.lints] in Cargo.toml always wins; team rules first, as with Ruff).
-- Lint reference: https://rust-lang.github.io/rust-clippy/master/
local warn = {
	"clippy::all", -- clippy's default set: correctness, style, complexity, perf
	"clippy::pedantic", -- stricter checks: casts, docs for errors/panics, needless clones...
	-- picked from clippy's "restriction" group (never enabled as a whole: its lints contradict)
	"clippy::unwrap_used", -- handle the error, or use expect("why it can't fail")
	"clippy::dbg_macro", -- leftover debugging
	"clippy::todo",
	"clippy::unimplemented",
	"clippy::undocumented_unsafe_blocks", -- every unsafe block needs a // SAFETY: comment
	"clippy::allow_attributes_without_reason", -- #[allow(...)] must say why
	"clippy::missing_docs_in_private_items", -- /// docs on every function, struct, field, const...
	-- (like Ruff's docstring rules; main() and tests are exempt)
	-- compiler lints that are off by default
	"missing_docs", -- //! crate docs at the top of main.rs / lib.rs, and docs on every pub item
	"rust_2018_idioms",
	"unused_qualifications",
}
local allow = {
	"clippy::must_use_candidate", -- pedantic, but wants #[must_use] on nearly every function
}

local lint_args = { "--" } -- after `--`: passed to clippy itself, not cargo
for _, lint in ipairs(warn) do
	vim.list_extend(lint_args, { "-W", lint })
end
for _, lint in ipairs(allow) do -- after the -W flags, so these win
	vim.list_extend(lint_args, { "-A", lint })
end

-- clippy.toml next to this file (lets tests unwrap, print...), used when the project has none
local clippy_conf_dir = vim.fn.stdpath("config") .. "/lua/lang/rust"

-- [lints], [lints.clippy], [workspace.lints]... in the workspace's Cargo.toml (or any above it)
local function has_own_lints(root)
	for _, manifest in ipairs(vim.fs.find("Cargo.toml", { path = root, upward = true, limit = math.huge })) do
		for _, line in ipairs(vim.fn.readfile(manifest)) do
			if line:match("^%s*%[lints[%.%]]") or line:match("^%s*%[workspace%.lints[%.%]]") then
				return true
			end
		end
	end
	return false
end

-- nvim-lspconfig's own before_init for rust-analyzer (sends the settings as initializationOptions,
-- adds the "run" code lens command); ours replaces it, so it's called from ours
local function lspconfig_before_init()
	local file = vim.api.nvim_get_runtime_file("lsp/rust_analyzer.lua", false)[1]
	return file and dofile(file).before_init
end

return {
	filetypes = { rust = {} }, -- formatted by rust-analyzer (rustfmt)
	external = { "rust_analyzer" },
	servers = {
		rust_analyzer = {
			settings = {
				["rust-analyzer"] = {
					check = { command = "clippy", allTargets = true }, -- tests, benches and examples too
				},
			},
			before_init = function(params, config)
				local root = config.root_dir
				local check = vim.tbl_get(config, "settings", "rust-analyzer", "check")
				if root and check then
					if not has_own_lints(root) then
						check.extraArgs = lint_args
					end
					if not vim.fs.root(root, { "clippy.toml", ".clippy.toml" }) then
						check.extraEnv = { CLIPPY_CONF_DIR = clippy_conf_dir }
					end
				end
				local original = lspconfig_before_init()
				if original then
					original(params, config)
				end
			end,
		},
	},
}
