vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(e)
        local data = e.data
        if data.spec.name == "nvim-treesitter" and data.kind == "update" then
            if not data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

local plugin_files = {
    "catppuccin",
    "lualine",
    "oil",
    "which-key",
    "highlight-colors",
    "harpoon",
    "telescope",
    "gitsigns",
    "lsp",
    "tools",
    "treesitter",
    "conform",
    "dap",
}

for _, name in ipairs(plugin_files) do
    require("elliot.plugins." .. name)
end
