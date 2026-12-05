vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local prettier_filetypes = {
    "javascript", "javascriptreact", "typescript", "typescriptreact", "css", "less",
    "scss", "json", "graphql", "markdown", "vue", "yaml", "html",
}

local formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    php = { "php_cs_fixer" },
    go = { "gofmt" },
    rust = { "rustfmt" },
}
for _, filetype in ipairs(prettier_filetypes) do
    formatters_by_ft[filetype] = { "prettier" }
end

require("conform").setup({
    formatters_by_ft = formatters_by_ft,
    formatters = {
        prettier = { require_cwd = true },
    },
    format_on_save = {
        timeout_ms = 2000,
        lsp_format = "fallback",
    },
})

vim.keymap.set("n", "<leader>f", function()
    require("conform").format({ lsp_format = "fallback" })
end, { desc = "Format" })
