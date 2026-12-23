-- vim.api.nvim_create_autocmd("BufNew", {
--     callback = function(event)
--         local buf = event.buf
--         if vim.api.nvim_buf_get_name(buf) == "" and vim.bo[buf].buftype == "" then
--             vim.bo[buf].filetype = "markdown"
--         end
--     end,
-- })

vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = { "typst", "markdown", "text" },
    callback = function()
        vim.opt.wrap = true
        vim.opt.linebreak = true
        -- vim.opt.spell = true
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function()
        vim.bo.textwidth = 60
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        if vim.bo.filetype == "" then
            vim.bo.filetype = "terminal" -- or any other identity
        end
    end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
    callback = function()
        -- checktime is invalid inside the command-line window
        if vim.fn.getcmdwintype() ~= "" then
            return
        end
        vim.cmd("checktime")
    end,
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
    callback = function(event)
        local msg = string.format("Reloaded %s (changed on disk)", event.file)
        -- Use vim.notify so it respects your notification provider
        vim.notify(msg, vim.log.levels.INFO, { title = "Auto-read" })
    end,
})
