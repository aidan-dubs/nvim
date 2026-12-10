return {

    { "tiagovla/scope.nvim", config = true },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            {
                "nvim-lua/plenary.nvim",
                -- "gbprod/yanky.nvim",
                { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
                "jvgrootveld/telescope-zoxide"
            },
            { "nvim-telescope/telescope-ui-select.nvim" },
        },
        config = function()
            -- local z_utils = require("telescope._extensions.zoxide.utils")
            require("telescope").setup({
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown(),
                    },
                    zoxide = {
                        prompt_title = "[ Zoxide List ]",

                        -- Zoxide list command with score
                        list_command = "zoxide query -ls",
                        mappings = {
                            default = {
                                action = function(selection)
                                    for _, bufnr in ipairs(vim.fn.tabpagebuflist()) do
                                        vim.cmd("silent! bd! " .. bufnr)
                                    end
                                end,
                                after_action = function(selection)
                                    vim.schedule(function()
                                        vim.cmd.tcd(selection.path)
                                        vim.cmd("Dashboard")
                                    end)
                                end,
                            },
                            ["<C-n>"] = {
                                action = function(selection)
                                    vim.cmd.tabnew()
                                end,
                                after_action = function(selection)
                                    vim.schedule(function()
                                        vim.cmd.tcd(selection.path)
                                        vim.cmd("Dashboard")
                                    end)
                                end,
                            },
                        }

                    }
                },

                pickers = {},
            })
            require("telescope").load_extension("ui-select")
            require("telescope").load_extension("zoxide")

            local telescope = require("telescope.builtin")

            vim.keymap.set("n", "<leader>fb", telescope.buffers, { desc = "Find Buffers" })
            vim.keymap.set("n", "<leader>F", telescope.live_grep, { desc = "Live Grep" })
            vim.keymap.set("n", "<leader>o", function()
                telescope.find_files({ hidden = true, file_ignore_patterns = { "^%.git/" } })
            end, { desc = "Find Files" })
            vim.keymap.set("n", "<leader>k", telescope.oldfiles, { desc = "Old Files" })
            vim.keymap.set("n", "<leader>fm", telescope.marks, { desc = "Find marks" })
            vim.keymap.set("n", "<leader>?", telescope.keymaps, { desc = "Find keymaps" })
            -- vim.keymap.set("n", "<leader>fd", telescope.lsp_definitions, { desc = "Find definitions" })
            -- vim.keymap.set("n", "<leader>fr", telescope.lsp_references, { desc = "Find references" })
            vim.keymap.set("n", "<leader>j", telescope.jumplist, { desc = "Jumplist" })
            vim.keymap.set("n", "z=", telescope.spell_suggest, { desc = "Spell suggest" })
            vim.keymap.set("n", "<leader>f", telescope.current_buffer_fuzzy_find, { desc = "Find in buffer" })

            vim.keymap.set("n", "<leader>fgc", telescope.git_commits, { desc = "Find commits" })
            vim.keymap.set("n", "<leader>fgb", telescope.git_branches, { desc = "Find branches" })
            vim.keymap.set("n", "<leader>fga", telescope.git_status, { desc = "Find status" })
            vim.keymap.set("n", "<leader>fgs", telescope.git_stash, { desc = "Find stash" })
            vim.keymap.set("n", "<A-z>", require("telescope").extensions.zoxide.list)

            -- vim.keymap.set(
            -- 	"n",
            -- 	"<leader>p",
            -- 	require("telescope").extensions.yank_history.yank_history,
            -- 	{ desc = "Yank History" }
            -- )
        end,
    },
}
