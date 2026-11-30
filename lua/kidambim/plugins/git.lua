return {
    {
        "tpope/vim-fugitive",
        cmd = { "Git", "G" },
        keys = {
            { "<leader>gs", vim.cmd.Git, desc = "Git status (fugitive)" },
        },
    },
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },
    {
        "FabijanZulj/blame.nvim",
        lazy = false,
        opts = {},
    },
}
