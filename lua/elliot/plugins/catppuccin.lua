vim.pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })

require("catppuccin").setup({
    flavour = "mocha",
    color_overrides = {
        -- Make all base colours the crust
        mocha = {
            base = "#1e1e2e",
            mantle = "#1e1e2e",
            crust = "#1e1e2e",
        },
    },
})
vim.cmd("colorscheme catppuccin")
