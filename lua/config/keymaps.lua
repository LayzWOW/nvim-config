local map = vim.keymap.set

-- Buffer operations
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save buffer" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Move lines up and down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up" })

-- Diagnostics navigation
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic details" })
map("n", "<leader>qf", vim.diagnostic.setloclist, { desc = "Diagnostic list" })

-- Code formatting (Clang-format for C / LSP format)
map({ "n", "v" }, "<leader>f", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format file or selection" })

-- File tree toggle
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })

-- Arduino commands (auto-saves and calls arduino-cli in background)
local arduino = require("config.arduino")
map("n", "<leader>ac", function() arduino.compile() end, { desc = "Arduino: Compile sketch" })
map("n", "<leader>au", function() arduino.upload() end, { desc = "Arduino: Upload sketch (/dev/ttyACM0)" })

-- Telescope fuzzy pickers
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep (search text)" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Open buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
map("n", "<leader>ds", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document symbols (IntelliSense)" })
map("n", "<leader>ws", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", { desc = "Workspace symbols" })

-- Markdown & Table Keymaps
map("n", "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", { desc = "Markdown: Toggle rendered view" })
map("n", "<leader>tm", "<cmd>TableModeToggle<CR>", { desc = "Markdown: Toggle auto-table mode" })
map("n", "<leader>tr", "<cmd>TableModeRealign<CR>", { desc = "Markdown: Re-align table" })

-- Tabpage navigation
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Tabs: Next tab" })
map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Tabs: Previous tab" })
map("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Tabs: Close tab" })
