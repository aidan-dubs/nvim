return {

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "tinted",
                disabled_filetypes = {
                    statusline = {},
                    winbar = {
                        -- "neo-tree",
                        "toggleterm",
                        "dashboard",
                        "directory",
                        "terminal"
                    },
                },
                always_show_tabline = false,
                globalstatus = true,
                always_divide_middle = true
            },
            extensions = {
                "lazy",
                "mason",
                -- "neo-tree",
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
                lualine_a = { { 'filename', path = 1 } },
            },
            inactive_winbar = {
                lualine_b = { { 'filename', path = 1 } },
            },
            tabline = {
                lualine_a = {
                    {
                        'tabs',
                        tab_max_length = 40,            -- Maximum width of each tab. The content will be shorten dynamically (example: apple/orange -> a/orange)
                        max_length = vim.o.columns / 3, -- Maximum width of tabs component.
                        -- Note:
                        -- It can also be a function that returns
                        -- the value of `max_length` dynamically.
                        mode = 1, -- 0: Shows tab_nr
                        -- 1: Shows tab_name
                        -- 2: Shows tab_nr + tab_name

                        path = 3, -- 0: just shows the filename
                        -- 1: shows the relative path and shorten $HOME to ~
                        -- 2: shows the full path
                        -- 3: shows the full path and shorten $HOME to ~

                        -- Automatically updates active tab color to match color of other components (will be overidden if buffers_color is set)
                        use_mode_colors = false,

                        show_modified_status = true, -- Shows a symbol next to the tab name if the file has been modified.
                        symbols = {
                            modified = '[+]',        -- Text to show when the file is modified.
                        },
                        fmt = function(name, context)
                            local cwd = vim.fn.getcwd(-1, context.tabnr)
                            return vim.fn.fnamemodify(cwd, ':t')
                        end,
                    }
                }
            }
        },
    },
    {
        "catgoose/nvim-colorizer.lua",
        event = "BufReadPre",
        opts = {
            parsers = {
                names = {
                    enable = false
                }
            },
        },
    },
    {
        "folke/todo-comments.nvim",
        dependencies = "nvim-lua/plenary.nvim",
        opts = {}
    },
    {
        "mawkler/modicator.nvim",
        opts = { show_warnings = false },
    },
    { "nvim-tree/nvim-web-devicons", opts = { default = true } },
}
