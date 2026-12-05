vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })

local languages = {
    "lua", "vim", "vimdoc", "query", "bash", "markdown", "markdown_inline",
    "javascript", "typescript", "tsx", "json", "yaml", "toml", "html", "css",
    "php", "go", "gomod", "python", "rust", "dockerfile",
}

local function install_parsers()
    require("nvim-treesitter").install(languages)
end

if vim.fn.executable("tree-sitter") == 1 then
    install_parsers()
else
    vim.api.nvim_create_autocmd("User", {
        pattern = "MasonToolsUpdateCompleted",
        once = true,
        callback = install_parsers,
    })
end

vim.api.nvim_create_autocmd("FileType", {
    callback = function(e)
        if pcall(vim.treesitter.start, e.buf) then
            vim.bo[e.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
