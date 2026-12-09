vim.pack.add({
    "https://github.com/nvim-neotest/nvim-nio",
    "https://github.com/rcarriga/nvim-dap-ui",
    "https://github.com/theHamsta/nvim-dap-virtual-text",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/jay-babu/mason-nvim-dap.nvim",
    "https://github.com/nvim-telescope/telescope-dap.nvim",
})

require("telescope").load_extension("dap")

local mason_dap = require("mason-nvim-dap")
local dap = require("dap")
local ui = require("dapui")
local dap_virtual_text = require("nvim-dap-virtual-text")

dap_virtual_text.setup()

mason_dap.setup({
    ensure_installed = require("elliot.runtimes").installable(
        { "php" },
        { php = "node" }
    ),
    automatic_installation = true,
    handlers = {
        function(config)
            require("mason-nvim-dap").default_setup(config)
        end,
    },
})

dap.adapters.php = {
    type = "executable",
    command = "node",
    args = { vim.fn.stdpath("data") .. '/mason/packages/php-debug-adapter/extension/out/phpDebug.js' }
}

dap.configurations.php = {
    {
        name = "PHP: Listen for Xdebug (port 9000)",
        type = "php",
        request = "launch",
        port = 9000,
    }
}

local DEBUGPY_PORT = 5678
local DOCKER_APP_ROOT = "/app"
local debugpy_python = vim.fn.expand("~/.local/share/uv/tools/debugpy/bin/python")

dap.adapters.python = function(callback, config)
    if config.request == "attach" then
        callback({ type = "server", host = config.connect.host, port = config.connect.port })
        return
    end
    callback({ type = "executable", command = debugpy_python, args = { "-m", "debugpy.adapter" } })
end

dap.configurations.python = {
    {
        name = "Python: Launch current file",
        type = "python",
        request = "launch",
        program = "${file}",
        pythonPath = function()
            local active_venv = vim.env.VIRTUAL_ENV and vim.env.VIRTUAL_ENV .. "/bin/python"
            local project_venv = vim.fn.getcwd() .. "/.venv/bin/python"
            for _, python in ipairs({ active_venv, project_venv }) do
                if python and vim.fn.executable(python) == 1 then
                    return python
                end
            end
            return vim.fn.exepath("python3")
        end,
    },
    {
        name = "Python: Attach to Docker (port " .. DEBUGPY_PORT .. ")",
        type = "python",
        request = "attach",
        connect = { host = "127.0.0.1", port = DEBUGPY_PORT },
        pathMappings = {
            { localRoot = vim.fn.getcwd(), remoteRoot = DOCKER_APP_ROOT },
        },
    },
}

ui.setup({
    layouts = { {
        elements = {
            {
                id = "scopes",
                size = 0.75
            },
            {
                id = "breakpoints",
                size = 0.25
            }
        },
        position = "left",
        size = 40
    } }
})

vim.fn.sign_define("DapBreakpoint", { text = "🐞" })

vim.keymap.set('n', '<Leader>bc', function() dap.continue() end, { desc = "Continue" })
vim.keymap.set('n', '<Leader>bo', function() dap.step_over() end, { desc = "Step over" })
vim.keymap.set('n', '<Leader>bi', function() dap.step_into() end, { desc = "Step into" })
vim.keymap.set('n', '<Leader>bu', function() dap.step_out() end, { desc = "Step out" })
vim.keymap.set('n', '<Leader>bb', function() dap.toggle_breakpoint() end, { desc = "Toggle breakpoint" })
vim.keymap.set('n', '<Leader>bs', function() dap.set_breakpoint() end, { desc = "Set breakpoint" })
vim.keymap.set('n', '<Leader>blp',
    function() dap.set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end,
    { desc = "Set log point" })
vim.keymap.set('n', '<Leader>bl', function() dap.run_last() end, { desc = "Run last" })

vim.keymap.set('n', '<Leader>be', function()
    dap.disconnect()
    dap.close()
    ui.close()
end, { desc = "Exit debugger" })

local widgets = require('dap.ui.widgets')
vim.keymap.set({ 'n', 'v' }, '<Leader>bh',
    function() widgets.hover() end, { desc = "Hover value" })
vim.keymap.set({ 'n', 'v' }, '<Leader>bp',
    function() widgets.preview() end, { desc = "Preview value" })

dap.listeners.before.attach.dapui_config = function()
    ui.open()
end
dap.listeners.before.launch.dapui_config = function()
    ui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
    ui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
    ui.close()
end
