return {
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
    },
    {
        "kylechui/nvim-surround",
        version = "^3.0.0",
        event = "VeryLazy",
        opts = {},
    },
    {
        "max397574/better-escape.nvim",
        opts = {},
    },
    {
        "mbbill/undotree",
        cmd = "UndotreeToggle",
        keys = {
            { "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Toggle Undotree" },
        },
    },
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {
            modes = {
                char = { enabled = true, highlight = { backdrop = false } },
            },
        },
        -- stylua: ignore
        keys = {
            { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
            { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
            { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
            { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
            { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
        },
    },
    {
        "nvim-telescope/telescope.nvim",
        -- 0.1.8 uses treesitter APIs removed in Neovim 0.12; track master instead
        branch = "master",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = "Telescope",
        keys = {
            { "<leader>pf", function() require("telescope.builtin").find_files() end, desc = "Telescope find files" },
            { "<C-p>", function() require("telescope.builtin").git_files() end, desc = "Telescope find git files" },
            { "<leader>ps", function() require("telescope.builtin").grep_string() end, desc = "Telescope grep string" },
            { "<leader>ds", function() require("telescope.builtin").lsp_document_symbols() end, desc = "Telescope document symbols" },
        },
    },
    {
        "theprimeagen/harpoon",
        config = function()
            require("harpoon").setup({
                menu = { width = vim.api.nvim_win_get_width(0) - 4 },
            })
            local mark = require("harpoon.mark")
            local ui = require("harpoon.ui")
            vim.keymap.set("n", "<leader>ha", mark.add_file, { desc = "Harpoon add file" })
            vim.keymap.set("n", "<leader>hh", ui.toggle_quick_menu, { desc = "Harpoon menu" })
            vim.keymap.set("n", "<leader>hj", function() ui.nav_file(1) end, { desc = "Harpoon file 1" })
            vim.keymap.set("n", "<leader>hk", function() ui.nav_file(2) end, { desc = "Harpoon file 2" })
            vim.keymap.set("n", "<leader>hi", function() ui.nav_file(3) end, { desc = "Harpoon file 3" })
            vim.keymap.set("n", "<leader>ho", function() ui.nav_file(4) end, { desc = "Harpoon file 4" })
        end,
    },
}
