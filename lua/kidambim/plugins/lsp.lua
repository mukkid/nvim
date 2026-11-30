-- LSP using Neovim 0.12's built-in vim.lsp.config / vim.lsp.enable.
-- nvim-lspconfig now only supplies default server configs (cmd, filetypes, root markers);
-- the old require('lspconfig').X.setup() API is gone.
local servers = { "rust_analyzer", "lua_ls", "pylsp", "gleam", "ocamllsp" }

return {
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            require("mason").setup()
            -- Also auto-enables any server you install with :Mason
            require("mason-lspconfig").setup()

            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })

            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        cargo = { allFeatures = true },
                        check = { command = "clippy" },
                    },
                },
            })

            vim.lsp.config("pylsp", {
                settings = {
                    pylsp = {
                        plugins = { pycodestyle = { maxLineLength = 120 } },
                    },
                },
            })

            -- Only enable servers that are actually installed, to avoid startup errors.
            for _, name in ipairs(servers) do
                local cmd = vim.lsp.config[name] and vim.lsp.config[name].cmd
                if type(cmd) == "table" and vim.fn.executable(cmd[1]) == 1 then
                    vim.lsp.enable(name)
                end
            end

            -- Neovim 0.12 ships default gr* LSP maps (grn, grr, ...). They make the `gr`
            -- mapping below wait for timeoutlen, so remove them in favour of your own keys.
            for _, lhs in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx" }) do
                pcall(vim.keymap.del, "n", lhs)
            end
            pcall(vim.keymap.del, "x", "gra")

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("kidambim_lsp", { clear = true }),
                desc = "LSP keymaps",
                callback = function(event)
                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
                    end
                    map("n", "K", vim.lsp.buf.hover, "Hover")
                    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
                    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
                    map("n", "go", vim.lsp.buf.type_definition, "Go to type definition")
                    map("n", "gr", vim.lsp.buf.references, "References")
                    map("n", "gs", vim.lsp.buf.signature_help, "Signature help")
                    map("n", "<F2>", vim.lsp.buf.rename, "Rename")
                    map({ "n", "x" }, "<F3>", function() vim.lsp.buf.format({ async = true }) end, "Format")
                    map("n", "<F4>", vim.lsp.buf.code_action, "Code action")
                    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
                    map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("n", "<leader>D", vim.lsp.buf.type_definition, "Type definition")
                    map("n", "<leader><C-d>", vim.diagnostic.open_float, "Line diagnostics")
                    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
                    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
                end,
            })
        end,
    },
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        config = function()
            local cmp = require("cmp")
            cmp.setup({
                snippet = {
                    expand = function(args) vim.snippet.expand(args.body) end,
                },
                preselect = "item",
                completion = { completeopt = "menu,menuone,noinsert" },
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "path" },
                }, {
                    { name = "buffer" },
                }),
                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-d>"] = cmp.mapping.scroll_docs(4),
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        local col = vim.fn.col(".") - 1
                        if cmp.visible() then
                            cmp.select_next_item({ behavior = "select" })
                        elseif col == 0 or vim.fn.getline("."):sub(col, col):match("%s") then
                            fallback()
                        else
                            cmp.complete()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping.select_prev_item({ behavior = "select" }),
                }),
            })
        end,
    },
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "LspAttach",
        priority = 1000,
        config = function()
            require("tiny-inline-diagnostic").setup({ preset = "powerline" })
            vim.diagnostic.config({ virtual_text = false })
        end,
    },
}
