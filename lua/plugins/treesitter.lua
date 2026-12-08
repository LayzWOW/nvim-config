return {
  -- Treesitter: accurate syntax highlighting, indentation, and code parsing
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = {
        "c",
        "cpp",
        "python",
        "go",
        "gomod",
        "lua",
        "vim",
        "vimdoc",
        "markdown",
        "markdown_inline",
        "bash",
        "json",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true, disable = { "c", "cpp" } },
    },
    config = function(_, opts)
      require("nvim-treesitter.install").prefer_git = true
      require("nvim-treesitter.configs").setup(opts)

      -- Fix nvim-treesitter master branch compatibility with Neovim 0.11+ where
      -- match[capture_id] in directives is a TSNode[] table instead of a TSNode.
      vim.treesitter.query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
        local capture_id = pred[2]
        local node = match[capture_id]
        if type(node) == "table" then
          node = node[1]
        end
        if not node then
          return
        end
        local injection_alias = vim.treesitter.get_node_text(node, bufnr):lower()
        local ok, parsers = pcall(require, "nvim-treesitter.parsers")
        if ok and parsers.ft_to_lang then
          metadata["injection.language"] = parsers.ft_to_lang(injection_alias)
        else
          metadata["injection.language"] = injection_alias
        end
      end, { force = true, all = true })
    end,
  },
}
