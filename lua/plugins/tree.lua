return {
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
}
