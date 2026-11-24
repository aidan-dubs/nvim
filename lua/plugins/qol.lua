return {

    {
        "chentoast/marks.nvim",
        opts = {},
    },

    {
        "gbprod/yanky.nvim",
        dependencies = {
            { "kkharji/sqlite.lua" },
        },
        opts = {
            ring = {
                storage = "sqlite",
                -- permanent_wrapper = require("yanky.wrappers").remove_carriage_return,
            },
            system_clipboard = {
                sync_with_ring = false,
            },
        },
        keys = {
            -- { "<leader>p", "<cmd>YankyRingHistory<cr>", mode = { "n", "x" }, desc = "Open Yank History" },
            {
                "y",
                "<Plug>(YankyYank)",
                mode = { "n", "x" },
                desc = "Yank text",
            },
            {
                "p",
                "<Plug>(YankyPutAfter)",
                mode = { "n", "x" },
                desc = "Put yanked text after cursor",
            },
            {
                "P",
                "<Plug>(YankyPutBefore)",
                mode = { "n", "x" },
                desc = "Put yanked text before cursor",
            },
            {
                "gp",
                "<Plug>(YankyGPutAfter)",
                mode = { "n", "x" },
                desc = "Put yanked text after selection",
            },
            {
                "gP",
                "<Plug>(YankyGPutBefore)",
                mode = { "n", "x" },
                desc = "Put yanked text before selection",
            },
            { "<c-p>", "<Plug>(YankyPreviousEntry)",             desc = "Select previous entry through yank history" },
            { "<c-n>", "<Plug>(YankyNextEntry)",                 desc = "Select next entry through yank history" },
            { "]p",    "<Plug>(YankyPutIndentAfterLinewise)",    desc = "Put indented after cursor (linewise)" },
            { "[p",    "<Plug>(YankyPutIndentBeforeLinewise)",   desc = "Put indented before cursor (linewise)" },
            { "]P",    "<Plug>(YankyPutIndentAfterLinewise)",    desc = "Put indented after cursor (linewise)" },
            { "[P",    "<Plug>(YankyPutIndentBeforeLinewise)",   desc = "Put indented before cursor (linewise)" },
            { ">p",    "<Plug>(YankyPutIndentAfterShiftRight)",  desc = "Put and indent right" },
            { "<p",    "<Plug>(YankyPutIndentAfterShiftLeft)",   desc = "Put and indent left" },
            { ">P",    "<Plug>(YankyPutIndentBeforeShiftRight)", desc = "Put before and indent right" },
            { "<P",    "<Plug>(YankyPutIndentBeforeShiftLeft)",  desc = "Put before and indent left" },
            { "=p",    "<Plug>(YankyPutAfterFilter)",            desc = "Put after applying a filter" },
            { "=P",    "<Plug>(YankyPutBeforeFilter)",           desc = "Put before applying a filter" },
        },
    },

    {
        "NeogitOrg/neogit",
        dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim", "nvim-telescope/telescope.nvim" },
        opts = {
            disable_commit_confirmation = true,
            kind = "tab",
            graph_style = "unicode",
            floating = {
                border = vim.o.winborder,
            },
            integrations = {
                telescope = true,
            },
        },
        keys = {
            {
                "<A-g>",
                function()
                    local neogit = require("neogit")

                    if neogit.status and neogit.status.is_open and neogit.status.is_open() then
                        neogit.close()
                    else
                        neogit.open()
                    end
                end,
                desc = "NeoGit",
            },
        },
    },

    {
        "lewis6991/gitsigns.nvim",
        opts = {
            current_line_blame = true,
        },
    },

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
            "MunifTanjim/nui.nvim",
            -- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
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
                -- mappings = {
                -- 	["P"] = {
                -- 		"toggle_preview",
                -- 		config = {
                -- 			use_float = false,
                -- 			-- use_image_nvim = true,
                -- 			-- use_snacks_image = true,
                -- 			-- title = 'Neo-tree Preview',
                -- 		},
                -- 	},
                -- },
            },
        },
    },

    {
        "notjedi/nvim-rooter.lua",
        opts = {
            rooter_patterns = { ".git", ".hg", ".svn", "main.typ", "main.tex" },
            trigger_patterns = { "*" },
            manual = false,
            fallback_to_parent = false,
            cd_scope = "global",
        },
    },
}
