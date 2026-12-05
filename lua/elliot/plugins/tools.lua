vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

local runtime_for = {
    ["prettier"] = "npm",
    ["php-cs-fixer"] = "php",
}

require("mason-tool-installer").setup({
    ensure_installed = require("elliot.runtimes").installable({
        "tree-sitter-cli",
        "prettier",
        "stylua",
        "ruff",
        "php-cs-fixer",
    }, runtime_for),
})
