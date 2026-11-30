return {
    "prettier/vim-prettier",
    build = "npm install --omit=dev",
    init = function()
        vim.g["prettier#autoformat_config_present"] = 1
    end,
}
