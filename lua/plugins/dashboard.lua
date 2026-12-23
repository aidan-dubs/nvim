return {
    {
        "nvimdev/dashboard-nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            'xvzc/chezmoi.nvim',
            -- "nvim-telescope/telescope.nvim",
        },
        enabled = true,
        event = function()
            if not vim.tbl_contains(vim.v.argv, "-c") then
                return "VimEnter"
            end
        end,
        config = function()
            local version = string.format("v%d.%d.%d", vim.version().major, vim.version().minor, vim.version().patch)
            require("dashboard").setup({
                theme = "doom",
                hide = {
                    statusline = false,
                    tabline = false,
                    winbar = false,
                },
                config = {
                    header = {
                        "  Neovim " .. version,
                        "",
                        "",
                    },
                    center = {
                        {
                            icon = "  ",
                            desc = "New File",
                            action = "enew",
                            key = "e",
                            key_format = '(%s)',
                        },
                        {
                            icon = "  ",
                            desc = "Directory",
                            action = "e .",
                            key = "d",
                            key_format = '(%s)',
                        },
                        -- {
                        --     icon = "  ",
                        --     desc = "Find File",
                        --     action = "Telescope find_files",
                        --     key = "o",
                        --     key_format = '(%s)',
                        -- },
                        -- {
                        --     icon = "  ",
                        --     desc = "Zoxide",
                        --     action = "Telescope zoxide list",
                        --     key = "z",
                        --     key_format = '(%s)',
                        -- },
                        {
                            icon = "  ",
                            desc = "Lazy sync",
                            action = "Lazy sync",
                            key_format = '(%s)',
                            key = "u",
                        },
                        {
                            icon = "  ",
                            desc = "TS Update",
                            action = "TSUpdate",
                            key_format = '(%s)',
                            key = "t",
                        },
                        {
                            icon = "󰅙  ",
                            desc = "Quit",
                            key_format = '(%s)',
                            action = "q",
                            key = "q",
                        },
                    },
                    footer = {
                    },
                    vertical_center = true
                },
            })
        end,
    },
}
