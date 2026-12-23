return {
    {
        "tinted-theming/tinted-nvim",
        priority = 1000,
        lazy = false,
        opts = {
            default_scheme = "base16-linux-vt",
            compile = false,
            apply_scheme_on_startup = false,
            use_lazy_specs = true,
            always_divide_middle = true,
            selector = { enabled = false },
            capabilities = {
                truecolor = true,
                undercurl = true,
                terminal_colors = true,
            },
            highlights = {
                integrations = {
                    -- telescope = true, -- default `true`
                    notify = true,  -- default `true`
                    cmp = true,     -- default `true`
                    blink = true,   -- default `true`
                    dapui = true,   -- default `true`
                    lualine = true, -- default `true`
                },

                -- Use Telescope highlights to find highlights
                overrides = function(palette)
                    return {
                        dashboardheader = { fg = "orange" },
                        dashboardicon = { fg = "purple" },
                        dashboarddesc = { fg = "darkest_gray" },
                        dashboardkey = { fg = "blue" },
                        dashboardfooter = { fg = "foreground" },
                        Visual = { bg = "foreground", fg = "background" },
                        PmenuSel = { bg = "foreground", fg = "background" },
                        LualineNormalA = { bg = "orange" },
                        LualineVisualA = { bg = "purple" },
                    }
                end,
            },
        },
        config = function(_, opts)
            -- Initialize tinted-nvim with your options
            require("tinted-nvim").setup(opts)

            -- Define your state directory path
            local state_dir = vim.fn.expand("~/.local/state/tinted-theming/")

            -- Helper function to read the theme name based on current background style
            local function apply_tinted_theme_for_bg()
                local bg = vim.o.background -- "dark" or "light"
                local file_path = state_dir .. "scheme_" .. bg

                local f = io.open(file_path, "r")
                if not f then
                    return
                end
                local scheme_name = f:read("*l")
                f:close()

                if scheme_name and scheme_name ~= "" then
                    -- Safely apply the colorscheme without triggering an infinite loop
                    vim.cmd("colorscheme " .. scheme_name)
                end
            end

            -- Create an autocommand that listens to Neovim's internal background changes
            vim.api.nvim_create_autocmd("OptionSet", {
                pattern = "background",
                callback = function()
                    apply_tinted_theme_for_bg()
                end,
            })

            -- Run once on startup so it aligns with the initial terminal background
            apply_tinted_theme_for_bg()
        end,
    },
}
