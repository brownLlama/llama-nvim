-- Language servers (completion, errors, go to definition); offers to install missing tools on file open.
-- Which servers and tools each language uses: lua/lang/

local asked = {}
local checked_ft = {} -- filetypes already checked this session

local function offer_install(ft, force)
	local names = require("lang").get(ft).tools
	if not names or (checked_ft[ft] and not force) then
		return
	end
	checked_ft[ft] = true
	local registry = require("mason-registry")
	registry.refresh(function()
		local missing = {}
		for _, name in ipairs(names) do
			local pkg = registry.get_package(name)
			if not pkg:is_installed() and (force or not asked[name]) then
				asked[name] = true
				table.insert(missing, pkg)
			end
		end
		if #missing == 0 then
			return
		end
		local list = table.concat(
			vim.tbl_map(function(p)
				return p.name
			end, missing),
			", "
		)
		vim.ui.select({ "Install", "Not now" }, { prompt = ft .. ": install " .. list .. "?" }, function(choice)
			if choice ~= "Install" then
				return
			end
			for _, pkg in ipairs(missing) do
				pkg:install(
					{},
					vim.schedule_wrap(function(ok, err)
						vim.notify(
							ok and ("Installed " .. pkg.name) or ("Failed " .. pkg.name .. ": " .. tostring(err))
						)
					end)
				)
			end
		end)
	end)
end

return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim" },
	config = function()
		-- Each server's settings come from its language file in lua/lang/
		local lang = require("lang")
		for name, config in pairs(lang.servers) do
			vim.lsp.config(name, config)
		end
		-- Servers installed outside Mason (e.g. rust-analyzer from rustup) start when they're on PATH
		for _, name in ipairs(lang.external) do
			if vim.fn.executable(vim.lsp.config[name].cmd[1]) == 1 then
				vim.lsp.enable(name)
			end
		end

		-- Starts every server Mason has installed, including ones installed later
		require("mason-lspconfig").setup({
			automatic_enable = { exclude = vim.list_extend({ "stylua" }, lang.external) },
		})

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(ev)
				vim.schedule(function()
					offer_install(ev.match)
				end)
			end,
		})
		vim.api.nvim_create_user_command("LspInstall", function()
			offer_install(vim.bo.filetype, true)
		end, {})

		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(ev)
				local client = vim.lsp.get_client_by_id(ev.data.client_id)
				if client and client:supports_method("textDocument/completion") then
					-- menu shows only the name and its kind (Function, Variable...), no detail text
					vim.lsp.completion.enable(true, client.id, ev.buf, {
						convert = function()
							return { menu = "" }
						end,
					})
				end
			end,
		})

		local sev = vim.diagnostic.severity
		vim.diagnostic.config({
			severity_sort = true,
			underline = { severity = sev.ERROR }, -- only errors are underlined
			virtual_text = { source = "if_many", spacing = 2 },
			float = { border = "rounded", source = "if_many" },
			signs = {
				text = { [sev.ERROR] = "", [sev.WARN] = "󰈸", [sev.INFO] = "󰋽", [sev.HINT] = "" },
			},
			-- show the message when jumping with ]d / [d
			jump = {
				on_jump = function(diagnostic, bufnr)
					if diagnostic then
						vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
					end
				end,
			},
		})
	end,
}
