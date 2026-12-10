return {

    {
        "akinsho/toggleterm.nvim",
        version = "*",

        opts = {
            autochdir = false,
            float_opts = {
                title_pos = "left",
                border = vim.o.winborder,
            },
            highlights = {
                Normal = { link = "NONE" },
                NormalFloat = { link = "NONE" },
                FloatBorder = { link = "FloatBorder" },
            },
            winbar = {
                enabled = false,
                name_formatter = function(term) --  term: Terminal
                    return term.bufnr
                end,
            },
            open_mapping = [[<M-cr>]],
            direction = "horizontal",
            shade_terminals = true,
            terminal_mappings = true,
            insert_mappings = true,
        },
    },
}
