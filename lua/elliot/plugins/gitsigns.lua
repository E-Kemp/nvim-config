vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
    on_attach = function(buffer)
        local gitsigns = require("gitsigns")
        local function map(lhs, rhs, desc, mode)
            vim.keymap.set(mode or "n", lhs, rhs, { buffer = buffer, desc = desc })
        end

        map("]c", function() gitsigns.nav_hunk("next") end, "Next hunk")
        map("[c", function() gitsigns.nav_hunk("prev") end, "Previous hunk")
        map("<leader>gs", gitsigns.stage_hunk, "Stage hunk")
        map("<leader>gr", gitsigns.reset_hunk, "Reset hunk")
        map("<leader>gs", function() gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selection", "v")
        map("<leader>gr", function() gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selection", "v")
        map("<leader>gS", gitsigns.stage_buffer, "Stage buffer")
        map("<leader>gu", gitsigns.undo_stage_hunk, "Undo stage hunk")
        map("<leader>gp", gitsigns.preview_hunk, "Preview hunk")
        map("<leader>gb", function() gitsigns.blame_line({ full = true }) end, "Blame line")
        map("<leader>gt", gitsigns.toggle_current_line_blame, "Toggle inline blame")
        map("<leader>gd", gitsigns.diffthis, "Diff against index")
    end,
})
