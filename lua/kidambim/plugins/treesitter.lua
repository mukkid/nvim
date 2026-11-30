-- nvim-treesitter "main" branch (the old "master" branch does not support Neovim 0.12).
-- It only installs parsers; highlighting itself is built into Neovim and started below.
-- Requires the `tree-sitter` CLI and a C compiler.
local ensure_installed = {
    "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
    "javascript", "rust", "python",
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false, -- does not support lazy-loading
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")
            local can_install = vim.fn.executable("tree-sitter") == 1

            if can_install then
                ts.install(ensure_installed)
            end

            -- Start treesitter highlighting for every buffer that has a parser,
            -- installing missing parsers on demand (replaces the old `auto_install = true`).
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("kidambim_treesitter", { clear = true }),
                callback = function(args)
                    local lang = vim.treesitter.language.get_lang(args.match) or args.match
                    if pcall(vim.treesitter.start, args.buf, lang) then
                        return
                    end
                    if can_install and vim.tbl_contains(ts.get_available(), lang) then
                        ts.install(lang):await(function()
                            vim.schedule(function()
                                if vim.api.nvim_buf_is_valid(args.buf) then
                                    pcall(vim.treesitter.start, args.buf, lang)
                                end
                            end)
                        end)
                    end
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        lazy = false,
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = { lookahead = true },
            })
            local select = require("nvim-treesitter-textobjects.select")
            local objects = {
                ia = "@parameter.inner", aa = "@parameter.outer",
                ["if"] = "@function.inner", af = "@function.outer",
                ic = "@class.inner", ac = "@class.outer",
            }
            for key, query in pairs(objects) do
                vim.keymap.set({ "x", "o" }, key, function()
                    select.select_textobject(query, "textobjects")
                end, { desc = query })
            end
        end,
    },
}
