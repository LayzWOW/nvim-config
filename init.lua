-- Leader key must be defined before plugins or keymaps are loaded
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core configuration modules
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Bootstrap lazy.nvim package manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Initialize plugins from lua/plugins/
require("lazy").setup({
    { import = "plugins" },
}, {
    checker = { enabled = false },
    change_detection = { notify = false },
    rocks = { enabled = false },
    ui = { border = "rounded" },
})

