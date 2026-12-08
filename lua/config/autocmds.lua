local map = vim.keymap.set

-- Highlight briefly on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight text on yank",
  callback = function()
    vim.highlight.on_yank({ higroup = "Visual", timeout = 180 })
  end,
})

-- Set .ino files to arduino filetype for LSP & syntax highlighting
vim.filetype.add({
  extension = {
    ino = "arduino",
    pde = "arduino",
  },
})

-- Terminal escape and navigation
vim.api.nvim_create_autocmd("TermOpen", {
  desc = "Terminal window keymaps",
  pattern = "term://*",
  callback = function()
    local o = { buffer = 0 }
    map("t", "<esc>", [[<C-\><C-n>]], o)
    map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], o)
    map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], o)
    map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], o)
    map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], o)
  end,
})

-- LSP Keymaps (active only when LSP attaches to buffer)
vim.api.nvim_create_autocmd("LspAttach", {
  desc = "LSP keybindings on attach",
  callback = function(ev)
    local o = { buffer = ev.buf }
    map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", o, { desc = "Hover documentation" }))
    map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", o, { desc = "Go to definition" }))
    map("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", o, { desc = "Go to declaration" }))
    map("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", o, { desc = "Go to implementation" }))
    map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", o, { desc = "Show references" }))
    map("n", "<C-k>", vim.lsp.buf.signature_help, vim.tbl_extend("force", o, { desc = "Signature help" }))
    map("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", o, { desc = "Rename symbol" }))
    map("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", o, { desc = "Code actions" }))

    -- Toggle Inlay Hints (inline parameter and type hints)
    if vim.lsp.inlay_hint then
      map("n", "<leader>th", function()
        local current = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
        vim.lsp.inlay_hint.enable(not current, { bufnr = ev.buf })
      end, vim.tbl_extend("force", o, { desc = "Toggle Inlay Hints" }))
    end
  end,
})

-- Dedicated Markdown formatting and buffer options
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  desc = "Markdown editing and formatting options",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.conceallevel = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.spell = false
  end,
})

-- Enforce 4-space indentation across all filetypes (prevents ftplugins from overriding gg=G)
vim.api.nvim_create_autocmd("FileType", {
  desc = "Enforce 4-space indentation",
  pattern = "*",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})

-- Use clang-format for gg=G in C/C++ so it matches :w formatting (when installed)
vim.api.nvim_create_autocmd("FileType", {
  desc = "Use clang-format for equalprg in C/C++",
  pattern = { "c", "cpp" },
  callback = function()
    if vim.fn.executable("clang-format") == 1 then
      vim.bo.equalprg = "clang-format --style='{BasedOnStyle: LLVM, IndentWidth: 4, AccessModifierOffset: 0}'"
    end
  end,
})
