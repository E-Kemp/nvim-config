local M = {}

function M.installable(tools, runtime_for)
    local installable = {}
    for _, tool in ipairs(tools) do
        local runtime = runtime_for[tool]
        if runtime == nil or vim.fn.executable(runtime) == 1 then
            table.insert(installable, tool)
        else
            vim.notify(tool .. " skipped: '" .. runtime .. "' not found on PATH", vim.log.levels.WARN)
        end
    end
    return installable
end

return M
