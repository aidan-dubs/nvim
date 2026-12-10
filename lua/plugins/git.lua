return {
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            current_line_blame = true,
            word_diff          = false
        },
    },

    {
        "NeogitOrg/neogit",
        dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim", "nvim-telescope/telescope.nvim" },
        opts = {
            disable_commit_confirmation = true,
            kind = "floating",
            graph_style = "unicode",
            floating = {
                border = vim.o.winborder,
            },
            integrations = {
                telescope = true,
                diffview = true,
            },
            commit_editor = {
                kind = "tab",
                show_staged_diff = true,
                staged_diff_split_kind = "vsplit",
                spell_check = true,
            }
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
}
