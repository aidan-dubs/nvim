return {

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "tinted",
            },
            extensions = {
                "lazy",
                "mason",
                "neo-tree",
                "nvim-dap-ui",
                "trouble",
                "toggleterm",
                -- "overseer",
            },
            sections = {
                lualine_c = {},
            },
            inactive_sections = {
                lualine_c = {},
                lualine_x = { 'location' },
            },
            winbar = {
                lualine_c = { { 'filename', path = 1 } },
            },
            inactive_winbar = {
                lualine_c = { { 'filename', path = 1 } },
            }
        },
    },
    {
        "catgoose/nvim-colorizer.lua",
        event = "BufReadPre",
        opts = {
            -- lazy_load = true,
            -- other setup options
        },
    },
    {
        "folke/todo-comments.nvim",
        dependencies = "nvim-lua/plenary.nvim",
        config = function()
            require("todo-comments").setup({
                -- your configuration comes here
                -- or leave it empty to use the default settings
                -- refer to the configuration section below
            })

            vim.keymap.set("n", "]t", function()
                require("todo-comments").jump_next()
            end, { desc = "Next todo comment" })

            vim.keymap.set("n", "[t", function()
                require("todo-comments").jump_prev()
            end, { desc = "Previous todo comment" })
        end,
    },
    {
        "mawkler/modicator.nvim",
        opts = { show_warnings = false },
    },
    { "nvim-tree/nvim-web-devicons", opts = { default = true } },
}
