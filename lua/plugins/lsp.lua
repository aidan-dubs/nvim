return {

    {
        "neovim/nvim-lspconfig",
    },

    {
        "mason-org/mason.nvim",

        dependencies = {

            "neovim/nvim-lspconfig",
            "nvim-lua/plenary.nvim",
        },
        config = true,
    },

    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {},
            automatic_enable = true,
        },
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {

            ensure_installed = {
                -- "ansible-language-server",
                -- "bash-debug-adapter",
                -- "bash-language-server",
                -- "black",
                -- "clang-format",
                -- "clangd",
                -- "codelldb",
                -- "cpptools",
                -- "debugpy",
                -- "gitlab-ci-ls",
                -- "gopls",
                -- "helm-ls",
                -- "isort",
                -- "jdtls",
                -- "jinja-lsp",
                -- "ltex-ls",
                -- "lua-language-server",
                -- "markdownlint",
                -- "prettierd",
                -- "python-lsp-server",
                -- "stylua",
                -- "systemd-lsp",
                -- "tinymist",
                -- "tofu-ls",
                -- "tofu_ls",
                -- "typstyle",
                -- "yaml-language-server",
                -- "yamlfmt",
            },

            integrations = {
                ["mason-lspconfig"] = true,
                -- ['mason-null-ls'] = true,
                ["mason-nvim-dap"] = true,
            },
        },
    },
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },

        opts = function()
            local function executable(bin)
                return vim.fn.executable(bin) == 1
            end

            local function available_formatters(bins)
                local formatters = {}
                for _, bin in ipairs(bins) do
                    if executable(bin) then
                        table.insert(formatters, bin)
                    end
                end
                return formatters
            end

            local js_formatters = available_formatters({ "prettierd", "prettier" })
            if #js_formatters > 0 then
                js_formatters.stop_after_first = true
            end

            return {
                -- Define your formatters
                formatters_by_ft = {
                    lua = available_formatters({ "stylua" }),
                    python = available_formatters({ "isort", "black" }),
                    typst = available_formatters({ "typstyle" }),
                    javascript = js_formatters,
                    markdown = available_formatters({ "markdownlint" }),
                    bash = available_formatters({ "beautysh" }),
                    zsh = available_formatters({ "beautysh" }),
                    sh = available_formatters({ "beautysh" }),
                    kubernetes = available_formatters({ "kube-linter" }),
                    -- java = { "clang-format" },
                },
                -- Set default options
                default_format_opts = {
                    lsp_format = "fallback",
                },
                -- Set up format-on-save
                format_on_save = { timeout_ms = 500 },
                -- Customize formatters
                formatters = {
                    shfmt = {
                        prepend_args = { "-i", "2" },
                    },
                },
            }
        end,
    },

    {

        "LittleEndianRoot/mason-conform",
        dependencies = {
            "stevearc/conform.nvim",
            "mason-org/mason.nvim",
        },
        opts = {
            ensure_installed = {},
            automatic_installation = false,
        },
    },

    {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
            library = {
                -- See the configuration section for more details
                -- Load luvit types when the `vim.uv` word is found
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
    -- { -- optional cmp completion source for require statements and module annotations
    -- 	"hrsh7th/nvim-cmp",
    -- 	opts = function(_, opts)
    -- 		opts.sources = opts.sources or {}
    -- 		table.insert(opts.sources, {
    -- 			name = "lazydev",
    -- 			group_index = 0, -- set group index to 0 to skip loading LuaLS completions
    -- 		})
    -- 	end,
    -- },
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPost", "BufWritePost", "InsertLeave" },
        config = function()
            local lint = require("lint")

            lint.linters_by_ft = {
                yaml = { "yamllint" },
                javascript = { "eslint_d" },
                typescript = { "eslint_d" },
            }

            vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
                callback = function()
                    lint.try_lint(nil, { ignore_errors = true })
                end,
            })
        end,
    },
    {
        "rshkarin/mason-nvim-lint",
        opts = {
            ensure_installed = {},
            automatic_installation = false,
        },
    },

    {
        "folke/trouble.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {},
        keys = {
            {
                "<leader>xx",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Trouble: Workspace diagnostics",
            },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble: Buffer diagnostics" },
            { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>",      desc = "Trouble: Symbols" },
            {
                "<leader>xl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "Trouble: LSP definitions/references",
            },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>",                   desc = "Trouble: Quickfix list" },
            { "]x",         "<cmd>Trouble next skip_groups=true jump=true<cr>", desc = "Trouble: Next item" },
            { "[x",         "<cmd>Trouble prev skip_groups=true jump=true<cr>", desc = "Trouble: Previous item" },
        },
    },
}
