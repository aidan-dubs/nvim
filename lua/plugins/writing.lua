return {
    {
        "lervag/vimtex",
        ft = "tex",
        cond = function()
            return vim.fn.executable("latexmk") == 1 and vim.fn.executable("lualatex") == 1
        end,
        init = function()
            vim.g.vimtex_view_enabled = 0
            vim.g.vimtex_syntax_enabled = 0
            vim.g.vimtex_syntax_conceal_disable = 1
            vim.g.vimtex_compiler_latexmk_engines = {
                _ = "-lualatex",
            }
            vim.g.vimtex_compiler_latexmk = {
                continous = 1,
                options = {
                    "-shell-escape",
                    "-synctex=1",
                    "-interaction=nonstopmode",
                    "-file-line-error",
                },
            }
            vim.api.nvim_create_autocmd("User", {
                pattern = "VimtexEventInitPost",
                callback = function()
                    vim.cmd("VimtexCompile")
                end,
            })
        end,
    },
    {
        "blackhat-7/vellum.nvim",
        ft = "markdown",
        keys = { { "<leader>mp", "<cmd>Vellum<cr>", desc = "Markdown preview" } },
        opts = {
            auto_open = false
        },
    },
    {
        "bullets-vim/bullets.nvim",
        ft = "markdown",
        opts = {
            enabled_file_types = { "markdown", "text", "gitcommit" },
        },
    },
    {
        'chomosuke/typst-preview.nvim',
        lazy = false, -- or ft = 'typst'
        version = '1.*',
        opts = { invert_colors = 'auto', dependencies_bin = { tinymist = 'tinymist' } }
    },
}
