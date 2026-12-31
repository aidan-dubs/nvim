vim.diagnostic.config({
    virtual_lines = {
        current_line = true,
    },
})

local function executable(bin)
    return vim.fn.executable(bin) == 1
end

-- vim.opt.loaded_node_provider = false
-- vim.opt.loaded_ruby_provider = false
-- vim.opt.loaded_perl_provider = false
if executable("rust-analyzer") then
    vim.lsp.enable("rust_analyzer")
end

if executable("gopls") then
    vim.lsp.enable("gopls")
end

vim.lsp.config("bashls", {
    filetypes = { "bash", "sh", "zsh" },
})
if executable("bash-language-server") then
    vim.lsp.enable("bashls")
end

vim.lsp.config("lua_ls", {
    on_init = function(client)
        if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if
                path ~= vim.fn.stdpath("config")
                and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
            then
                return
            end
        end

        client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
            runtime = {
                -- Tell the language server which version of Lua you're using (most
                -- likely LuaJIT in the case of Neovim)
                version = "LuaJIT",
                -- Tell the language server how to find Lua modules same way as Neovim
                -- (see `:h lua-module-load`)
                path = {
                    "lua/?.lua",
                    "lua/?/init.lua",
                },
            },
            -- Make the server aware of Neovim runtime files
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                    -- Depending on the usage, you might want to add additional paths
                    -- here.
                    "${3rd}/luv/library",
                    "${3rd}/busted/library",
                },
                -- Or pull in all of 'runtimepath'.
                -- NOTE: this is a lot slower and will cause issues when working on
                -- your own configuration.
                -- See https://github.com/neovim/nvim-lspconfig/issues/3189
                -- library = {
                --   vim.api.nvim_get_runtime_file('', true),
                -- }
            },
            diagnostics = {
                globals = { "s", "t", "i", "c", "f", "d", "l", "sn", "isn", "rep", "fmt", "types" },
            },
        })
    end,
    settings = {
        Lua = {},
    },
})
if executable("lua-language-server") then
    vim.lsp.enable("lua_ls")
end

vim.lsp.config("pylsp", {
    settings = {
        pylsp = {
            plugins = {
                pylsp_mypy = {
                    enabled = true,
                },
            },
        },
    },
})
if executable("pylsp") then
    vim.lsp.enable("pylsp")
end

vim.lsp.config("matlab_ls", {
    settings = {
        MATLAB = {
            indexWorkspace = false,
            matlabConnectionTiming = "onStart",
            prewarmGraphics = false,
            telemetry = false,
            installPath = "/home/awillingham/matlab/2025b", -- NOTE: Set this to your MATLAB installation path.
        },
    },
})
if executable("matlab-language-server") then
    vim.lsp.enable("matlab_ls")
end
