-- NvChad v2.5 — same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "chadracula",
}

-- Extra tools for :MasonInstallAll
-- (LSPs passed to vim.lsp.enable and conform formatters are added automatically)
M.mason = {
  pkgs = {
    "rust-analyzer",
    "shellcheck", -- used by bash-language-server
    "markdownlint",
    "luau-lsp",
    "quick-lint-js",
    "js-debug-adapter",
  },
}

return M
