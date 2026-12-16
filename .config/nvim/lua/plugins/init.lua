return {
  -- formatting (replaces null-ls) - https://github.com/stevearc/conform.nvim
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- lsp - https://github.com/neovim/nvim-lspconfig
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- treesitter - https://github.com/nvim-treesitter/nvim-treesitter
  -- :TSInstallAll installs this list
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- NvChad defaults
        "lua",
        "luadoc",
        "printf",
        "vim",
        "vimdoc",
        -- mine
        "bash",
        "rust",
        "toml",
        "typescript",
        "javascript",
        "markdown",
        "markdown_inline", -- needed by render-markdown
        "python",
        "json",
        "yaml",
        "smithy",
      },
    },
  },

  -- file tree on the right, with git status
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      git = { enable = true },
      renderer = { icons = { show = { git = true } } },
      view = { side = "right" },
    },
  },

  -- tmux - https://github.com/christoomey/vim-tmux-navigator
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
  },

  -- git blame - https://github.com/APZelos/blamer.nvim
  {
    "APZelos/blamer.nvim",
    cmd = "BlamerToggle",
  },

  -- debugger - https://github.com/mfussenegger/nvim-dap
  {
    "mfussenegger/nvim-dap",
    cmd = { "DapToggleBreakpoint", "DapContinue" },
  },

  ---------------------------------------------------------------------------
  -- Rust
  ---------------------------------------------------------------------------

  -- rust.vim - https://github.com/rust-lang/rust.vim
  {
    "rust-lang/rust.vim",
    ft = "rust",
    init = function()
      vim.g.rustfmt_autosave = 1
    end,
  },

  -- rustaceanvim (replaces archived rust-tools.nvim) - https://github.com/mrcjkb/rustaceanvim
  -- Lazy by itself: loads on rust files. Uses rust-analyzer from Mason/PATH.
  -- NvChad keymaps attach via its global LspAttach autocmd, no on_attach needed.
  {
    "mrcjkb/rustaceanvim",
    lazy = false,
  },

  -- crates.nvim - https://github.com/Saecki/crates.nvim
  -- In-process LSP gives completion/hover/actions in Cargo.toml (works with nvim-cmp)
  {
    "Saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      lsp = {
        enabled = true,
        completion = true,
        actions = true,
        hover = true,
      },
    },
  },

  ---------------------------------------------------------------------------
  -- Markdown
  ---------------------------------------------------------------------------

  -- In-buffer rendering - https://github.com/MeanderingProgrammer/render-markdown.nvim
  -- :RenderMarkdown toggle  (<leader>mr)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  -- Editing helpers (lists, links, inline styles) - https://github.com/tadmccorkle/markdown.nvim
  {
    "tadmccorkle/markdown.nvim",
    ft = "markdown",
    opts = {},
  },

  -- Browser preview - https://github.com/iamcco/markdown-preview.nvim
  -- :MarkdownPreviewToggle  (<leader>mp)
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    init = function()
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_page_title = "「${name}」"
      vim.g.mkdp_filetypes = { "markdown" }
    end,
  },
}
