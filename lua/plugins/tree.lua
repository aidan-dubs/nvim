return {

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
            "MunifTanjim/nui.nvim",
            -- { "3rd/image.nvim", opts = {} }, -- Optional image support in preview window: See `# Preview Mode` for more information
        },
        keys = {
            {
                "<A-\\>",
                function()
                    vim.cmd("Neotree toggle")
                end,
                mode = { "n", "i", "t" },
                desc = "Neo-tree: Toggle",
            },
        },
        lazy = false, -- neo-tree will lazily load itself
        ---@module "neo-tree"
        ---@type neotree.Config?
        opts = {
            popup_border_style = "",
            close_if_last_window = true,
            -- open_files_do_not_replace_types = { "edgy" },
            filesystem = {
                -- Must be nested here: neo-tree reads config.filesystem.hijack_netrw_behavior,
                -- not the top-level key. Default is "open_default" which ignores our setting.
                hijack_netrw_behavior = "open_current",
                follow_current_file = {
                    enabled = true,
                    leave_dirs_open = true,
                },
                filtered_items = {
                    hide_dotfiles = false,
                },
                use_libuv_file_watcher = true,
            },
            window = {
                position = "left",
                popup = {
                    border = vim.o.winborder,
                },
                mappings = {
                    ["P"] = {
                        "toggle_preview",
                        config = {
                            use_float = false,
                            use_image_nvim = true,
                            -- use_snacks_image = true,
                            -- title = 'Neo-tree Preview',
                        },
                    },
                },
            },
        },
    },

    {
        "wsdjeg/rooter.nvim",
        opts = {
            root_patterns = { ".git/", ".hg/", ".svn/", "main.typ", "main.tex" },
            command = 'tcd',
            project_non_root = 'current',
            enable_cache = false,
            outermost = true,
            exclude_patterns = {
                '%[denite%]',
                'denite%-filter',
                '%[defx%]',
                '^git://',     -- git.vim
                '^neo%-tree',  -- neo-tree.nvim
                '^NvimTree_',  -- nvim-tree.nvim
                '^__Tagbar__', -- tagbar.vim
                'Dashboard',
                'Telescope',
            },

        },
    },
    -- {
    --     "3rd/image.nvim",
    --     opts = { ... },
    --     build = false, -- This option disables build.
    -- },
}
