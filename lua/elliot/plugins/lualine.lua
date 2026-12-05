vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
})

local MAX_BRANCH_LENGTH = 30

require("lualine").setup({
    options = {
        theme = "catppuccin-mocha",
    },
    sections = {
        lualine_b = {
            {
                "branch",
                fmt = function(str)
                    if string.len(str) > MAX_BRANCH_LENGTH then
                        return str:sub(1, MAX_BRANCH_LENGTH - 4) .. "~..."
                    else
                        return str
                    end
                end
            },
            "diagnostics"
        },
        lualine_c = { "filename", "diff" },
        lualine_x = {},
        lualine_y = {
            {
                "filetype",
                icon_only = true,
            }
        },
    },
})
