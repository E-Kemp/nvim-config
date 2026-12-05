vim.pack.add({ "https://github.com/folke/which-key.nvim" })

vim.o.timeout = true
vim.o.timeoutlen = 300

require("which-key").setup()

require("which-key").add({
    { "<leader>b", group = "Debug" },
    { "<leader>g", group = "Git" },
    { "<leader>p", group = "Project / find" },
    { "<leader>v", group = "LSP / help" },
    { "<leader>vr", group = "References / rename" },
})
