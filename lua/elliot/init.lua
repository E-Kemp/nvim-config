require("elliot.remap")
require("elliot.set")
require("elliot.lazy_init")

-- nvim-highlight-colors renders swatches instead
vim.lsp.document_color.enable(false)

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(e)
        local client = vim.lsp.get_client_by_id(e.data.client_id)
        if client then
            -- Forces Neovim 0.12 to strictly use LSP rules for quotes and completion
            vim.lsp.completion.enable(true, client.id)
        end

        local opts = { buffer = e.buf }
        vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
        vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
        vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
        vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
        vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
        vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
        vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
        vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
        vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
        vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
    end
})

-- Prettier autocmd --
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.js", "*.jsx", "*.ts", "*.tsx", "*.css", "*.less", "*.scss", "*.json", "*.graphql", "*.md", "*.vue", "*.yaml", "*.html" },
  command = "Prettier",
})


-- DAP Configuration!! --
local mason_dap = require("mason-nvim-dap")
local dap = require("dap")
local ui = require("dapui")
local dap_virtual_text = require("nvim-dap-virtual-text")

dap_virtual_text.setup()

mason_dap.setup({
    ensure_installed = { "php-debug-adapter" },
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

vim.keymap.set('n', '<Leader>bc', function() dap.continue() end, { desc = "Debug continue" })
vim.keymap.set('n', '<Leader>bo', function() dap.step_over() end, { desc = "Debug step over" })
vim.keymap.set('n', '<Leader>bi', function() dap.step_into() end, { desc = "Debug step into" })
vim.keymap.set('n', '<Leader>bu', function() dap.step_out() end, { desc = "Debug step out" })
vim.keymap.set('n', '<Leader>bb', function() dap.toggle_breakpoint() end, { desc = "Debug toggle breakpoint" })
vim.keymap.set('n', '<Leader>bs', function() dap.set_breakpoint() end, { desc = "Debug set breakpoint" })
vim.keymap.set('n', '<Leader>blp',
    function() dap.set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end,
    { desc = "Debug set breakpoint w/ message" })
vim.keymap.set('n', '<Leader>bl', function() dap.run_last() end, { desc = "Debug run last" })

vim.keymap.set('n', '<Leader>be', function()
    dap.disconnect()
    dap.close()
    ui.close()
end, { desc = "Exit debugger" })

local widgets = require('dap.ui.widgets')
vim.keymap.set({ 'n', 'v' }, '<Leader>bh',
    function() widgets.hover() end, { desc = "Debug widget hover" })
vim.keymap.set({ 'n', 'v' }, '<Leader>bp',
    function() widgets.preview() end, { desc = "Debug preview" })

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
