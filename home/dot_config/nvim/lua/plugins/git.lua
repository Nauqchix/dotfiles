return {
    {
        "lewis6991/gitsigns.nvim",

        event = {
            "BufReadPre",
            "BufNewFile",
        },

        opts = {},

        keys = {
            {
                "]c",
                "<cmd>Gitsigns next_hunk<CR>",
                desc = "Next git change",
            },

            {
                "[c",
                "<cmd>Gitsigns prev_hunk<CR>",
                desc = "Previous git change",
            },

            {
                "<leader>gp",
                "<cmd>Gitsigns preview_hunk<CR>",
                desc = "Preview git change",
            },

            {
                "<leader>gb",
                "<cmd>Gitsigns blame_line<CR>",
                desc = "Git blame line",
            },

            {
                "<leader>gr",
                "<cmd>Gitsigns reset_hunk<CR>",
                desc = "Reset git change",
            },
        },
    },
}
