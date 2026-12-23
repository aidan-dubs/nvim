return {
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            current_line_blame = true,
            word_diff          = false
        },
    },
    {
        "nvim-mini/mini-git",
        opts = {},
        config = function(_, opts)
            require("mini.git").setup(opts)
        end,
        version = false,
    },
    "sindrets/diffview.nvim",
    {
        "linrongbin16/gitlinker.nvim",
        cmd = "GitLink",
        -- local host_pattern = "^forge%..+"
        opts = {
            router = {

                browse = {
                    ["^forge%..+"] = "https://{_A.HOST}/"
                        .. "{_A.ORG}/"
                        .. "{_A.REPO}/src/commit/"
                        .. "{_A.REV}/"
                        .. "{_A.FILE}?display=source" -- '?display=source'
                        .. "#L{_A.LSTART}"
                        .. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}"
                },

                blame = {

                    ["^forge%..+"] = "https://{_A.HOST}/"
                        .. "{_A.ORG}/"
                        .. "{_A.REPO}/blame/commit/"
                        .. "{_A.REV}/"
                        .. "{_A.FILE}?display=source" -- '?display=source'
                        .. "#L{_A.LSTART}"
                        .. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
                },
                current_branch = {
                    ["^forge%..+"] = "https://{_A.HOST}/"
                        .. "{_A.ORG}/"
                        .. "{_A.REPO}/src/branch/"
                        .. "{_A.CURRENT_BRANCH}/"
                        .. "{_A.FILE}?display=source" -- '?display=source'
                        .. "#L{_A.LSTART}"
                        .. "{(_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or '')}",
                }
            }
        },
        -- keys = {
        --     {
        --         "<leader>gy",
        --         "<cmd>GitLink<cr>",
        --         mode = { "n", "v" },
        --         desc = "Copy git permalink",
        --     },
        --     {
        --         "<leader>gY",
        --         "<cmd>GitLink!<cr>",
        --         mode = { "n", "v" },
        --         desc = "Open git permalink",
        --     },
        -- },
    },

}
