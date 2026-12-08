return {
  -- Package Manager for LSPs and tools
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- Bridge between Mason and Neovim LSP
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    config = function()
      -- Connect blink.cmp completion capabilities to Neovim LSP
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- Clangd: C/C++ language server (IntelliSense)
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
          "--header-insertion=never",
          "--function-arg-placeholders=true",
          -- Query driver allows clangd to find system headers, Raylib, GCC, and ARM toolchains
          "--query-driver=**",
        },
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "arduino" },
        root_markers = {
          ".clangd",
          ".clang-tidy",
          ".clang-format",
          "compile_commands.json",
          "compile_flags.txt",
          "configure.ac",
          ".git",
        },
      })

      -- Python language server
      vim.lsp.config("basedpyright", {})

      -- Go language server
      vim.lsp.config("gopls", {
        cmd = { "gopls" },
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_markers = { "go.work", "go.mod", ".git" },
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
              shadow = true,
            },
            staticcheck = true,
            completeUnimported = true,
            usePlaceholders = true,
          },
        },
      })

      -- Mason ensures Python and Go LSPs are installed
      -- clangd is already installed system-wide via Ubuntu apt (/usr/bin/clangd v21.1.8)
      require("mason-lspconfig").setup({
        ensure_installed = { "basedpyright", "gopls" },
        automatic_enable = true,
      })

      -- Explicitly activate clangd, basedpyright & gopls so IntelliSense starts immediately
      vim.lsp.enable({ "clangd", "basedpyright", "gopls" })
    end,
  },
}
