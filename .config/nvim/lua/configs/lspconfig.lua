require("nvchad.configs.lspconfig").defaults() -- also enables lua_ls

-- rust_analyzer is handled by rustaceanvim, do not enable it here
local servers = {
  "html",
  "cssls",
  "bashls",
  "jsonls",
  "java_language_server",
}
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
