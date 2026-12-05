vim.pack.add({ "https://github.com/brenoprata10/nvim-highlight-colors" })

vim.opt.termguicolors = true
require("nvim-highlight-colors").setup({
    render = "virtual",
    virtual_symbol = '███',
    virtual_symbol_suffix = '',
    enable_tailwind = true
})
