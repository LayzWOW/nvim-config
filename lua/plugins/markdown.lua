return {
  -- Render Markdown: renders math (LaTeX symbols), tables, callouts, checkboxes & headers
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    ft = { "markdown" },
    opts = {
      -- Disable uninstalled optional parsers to silence checkhealth warnings
      html = { enabled = false },
      yaml = { enabled = false },
      heading = {
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      code = {
        enabled = true,
        sign = false,
        style = "full",
        border = "thin",
      },
      latex = {
        enabled = false,
      },
      pipe_table = {
        enabled = true,
        style = "full",
        cell = "padded",
        border = {
          "┌", "┬", "┐",
          "├", "┼", "┤",
          "└", "┴", "┘",
          "│", "─",
        },
      },
      callout = {
        note = { raw = "[!NOTE]", rendered = "󰋽 Note", highlight = "RenderMarkdownInfo" },
        tip = { raw = "[!TIP]", rendered = "󰌶 Tip", highlight = "RenderMarkdownSuccess" },
        important = { raw = "[!IMPORTANT]", rendered = "󰅾 Important", highlight = "RenderMarkdownHint" },
        warning = { raw = "[!WARNING]", rendered = "󰀪 Warning", highlight = "RenderMarkdownWarn" },
        caution = { raw = "[!CAUTION]", rendered = "󰳦 Caution", highlight = "RenderMarkdownError" },
      },
      checkbox = {
        enabled = true,
      },
    },
  },

  -- Auto-aligning and formatting markdown tables as you type
  {
    "dhruvasagar/vim-table-mode",
    ft = { "markdown" },
    init = function()
      -- Markdown compatible table syntax
      vim.g.table_mode_corner = "|"
      vim.g.table_mode_corner_corner = "|"
      vim.g.table_mode_header_fillchar = "-"
      vim.g.table_mode_auto_align = 1
    end,
  },
}
