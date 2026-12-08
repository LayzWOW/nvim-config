return {
  -- Auto-formatting on save
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>f",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        python = { "ruff_format", "black", stop_after_first = true },
        go = { "goimports", "gofmt" },
        lua = { "stylua" },
      },
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if (ft == "c" or ft == "cpp") and vim.fn.executable("clang-format") == 0 then
          return nil
        end
        return {
          timeout_ms = 500,
          lsp_format = "fallback",
        }
      end,
      formatters = {
        ["clang-format"] = {
          prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4, AccessModifierOffset: 0}" },
        },
        stylua = {
          prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
        },
      },
    },
  },
}
