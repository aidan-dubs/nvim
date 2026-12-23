return {
    {
        'xvzc/chezmoi.nvim',
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope.nvim",
        },
        opts = {
            edit = {
                watch = true,
                ignore_patterns = {
                    "run_onchange_.*",
                    "run_once_.*",
                    "%.chezmoiignore",
                    "%.chezmoitemplate",
                    "%.chezmoiexternal.*",
                    "%.chezmoiroot",
                    "%.chezmoiversion",
                },

            }


        },

        keys = {
            -- {
            --     "<leader>cz",
            --     function()
            --         require("chezmoi.pick").telescope()
            --     end,
            --     desc = "Chezmoi: search all files"
            -- },
        }
    }
}
