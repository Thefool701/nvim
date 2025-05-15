return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		-- Import mason with error handling
		local mason_status, mason = pcall(require, "mason")
		if not mason_status then
			vim.notify("Failed to load mason", vim.log.levels.ERROR)
			return
		end

		-- Import mason-lspconfig
		local mason_lspconfig_status, mason_lspconfig = pcall(require, "mason-lspconfig")
		if not mason_lspconfig_status then
			vim.notify("Failed to load mason-lspconfig", vim.log.levels.ERROR)
			return
		end

		-- Import mason-tool-installer
		local mason_tool_installer_status, mason_tool_installer = pcall(require, "mason-tool-installer")
		if not mason_tool_installer_status then
			vim.notify("Failed to load mason-tool-installer", vim.log.levels.ERROR)
			return
		end

		-- Enable mason and configure icons
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
				border = "rounded", -- Consistent with lsp-config.lua
			},
		})

		mason_lspconfig.setup({
			ensure_installed = {
				"html",
				"cssls",
				"tailwindcss",
				"svelte",
				"lua_ls",
				"harper_ls",
				"jdtls",
				"clangd",
				"gopls",
				"cobol_ls",
			},
			automatic_installation = true,
		})

		mason_tool_installer.setup({
			ensure_installed = {
				"prettier", -- Formatter for JS/TS/HTML/CSS
				"stylua", -- Lua formatter
				"eslint_d", -- Linter for JS/TS
				"crlfmt", -- Formatter for Go
				"clang-format", -- Formatter for C/C++
				"google-java-format", -- Formatter for Java
			},
		})
	end,
}
