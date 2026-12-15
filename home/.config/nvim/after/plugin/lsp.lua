vim.lsp.enable("clangd")
vim.lsp.enable("digestif")
vim.lsp.enable("gopls")
vim.lsp.enable("gradle_ls")
vim.lsp.enable("lemminx")
vim.lsp.enable("stylua")
vim.lsp.enable("neocmake")
vim.lsp.enable("ty")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("taplo")
vim.lsp.enable("tsc")
vim.lsp.enable("kotlin_lsp")
vim.lsp.enable("yamlls")
vim.lsp.enable("tailwindcss")
vim.lsp.enable("html")
vim.lsp.enable("nginx_language_server")
vim.lsp.enable("sqruff")
vim.lsp.enable("dartls")

if vim.fn.has("win32") ~= 1 then
	vim.lsp.enable("bashls")
	vim.lsp.enable("fish_lsp")
end

vim.lsp.config("roslyn_ls", {
	settings = {
		["csharp|background_analysis"] = {
			dotnet_analyzer_diagnostics_scope = "openFiles",
			dotnet_compiler_diagnostics_scope = "openFiles",
		},
	},
})
vim.lsp.enable("roslyn_ls")

vim.lsp.config["astro"] = { init_options = { typescript = { tsdk = "/usr/lib/node_modules/typescript/lib" } } }
vim.lsp.enable("astro")

vim.lsp.config("jsonls", { init_options = { provideFormatter = false } })
vim.lsp.enable("jsonls")
