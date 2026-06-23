-- This plugin is for the bottom status line

-- Max length of the branch name
Max_Length = 30

return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "catppuccin/nvim",
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        require("lualine").setup({
            options = {
                theme = "catppuccin-mocha",
            },
            sections = {
                lualine_b = {
                    {
                        "branch",
                        fmt = function(str)
                            if string.len(str) > Max_Length then
                                return str:sub(1, Max_Length - 4) .. "~..."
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
    end
}
