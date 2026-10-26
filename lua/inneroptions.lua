local M = {}
function M.enable_inner_options()
    return os.getenv("ENABLE_NVIM_INNER_OPTIONS") ~= nil
end

function M.setup()
    if not M.enable_inner_options() then
        vim.notify("inner options is not enabled", vim.log.levels.WARN, { title = "inner options" })
        return
    end

    local augroup = vim.api.nvim_create_augroup("inner_commands", { clear = true })
    vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
        group = augroup,
        pattern = "*.ps",
        callback = function()
            vim.cmd("set filetype=json")
        end,
    })
end

return M
