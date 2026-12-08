return {
    -- Colorscheme: Gruvbox
    {
        "morhetz/gruvbox",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("gruvbox")

            -- Frosted glass: clear editor backgrounds so Ghostty's blur shows through
            local function clear_bg()
                local groups = {
                    "Normal", "NormalNC", "NormalFloat", "SignColumn",
                    "EndOfBuffer", "LineNr", "CursorLineNr", "FoldColumn",
                    "StatusLine", "StatusLineNC", "TabLineFill",
                }
                for _, group in ipairs(groups) do
                    vim.api.nvim_set_hl(0, group, { bg = "none" })
                end
            end

            clear_bg()
            -- Re-apply if the colorscheme ever gets reloaded
            vim.api.nvim_create_autocmd("ColorScheme", { callback = clear_bg })
        end,
    },

    -- Icon set
    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
    },

    -- Statusline
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "gruvbox",
                component_separators = { left = "|", right = "|" },
                section_separators = { left = "", right = "" },
            },
        },
    },

    -- Indent guides
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = "VeryLazy",
        opts = {
            indent = { char = "│" },
        },
        config = function(_, opts)
            vim.api.nvim_set_hl(0, "IblIndent", { fg = "#3c3836", nocombine = true })
            vim.api.nvim_set_hl(0, "IblScope", { fg = "#504945", nocombine = true })
            require("ibl").setup(opts)
        end,
    },
}
