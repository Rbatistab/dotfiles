require "nvchad.mappings"

local map = vim.keymap.set

-- general
map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("i", "jj", "<ESC>", { desc = "Escape insert mode" })
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<CR>", { desc = "Save file" })

-- universal exit
map("n", "qqq", "<cmd>q<CR>", { desc = "Exit" })
map({ "i", "v" }, "qqq", "<ESC><cmd>q<CR>", { desc = "Exit" })

-- tmux navigation (overrides NvChad's <C-hjkl> window switch)
map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "window left" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "window right" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "window down" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "window up" })

-- terminal
map("t", "<C-P>", "<C-\\><C-N>", { desc = "escape terminal mode" })

-- dap
map("n", "<leader>db", "<cmd>DapToggleBreakpoint<CR>", { desc = "Toggle breakpoint" })
map("n", "<leader>dus", function()
  local widgets = require "dap.ui.widgets"
  widgets.sidebar(widgets.scopes).open()
end, { desc = "Open debugger sidebar" })

-- crates
map("n", "<leader>rcu", function()
  require("crates").upgrade_all_crates()
end, { desc = "Update all crates" })

-- markdown
map("n", "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", { desc = "Markdown toggle in-buffer render" })
map("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown toggle browser preview" })
