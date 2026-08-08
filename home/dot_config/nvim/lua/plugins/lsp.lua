return {
    {
        "mason-org/mason-lspconfig.nvim",

        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {},
            },

            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },

        config = function()
            -- Cho tất cả LSP biết blink.cmp hỗ trợ completion
            local capabilities = require("blink.cmp").get_lsp_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            -- Config riêng cho Lua
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },

                        workspace = {
                            checkThirdParty = false,
                            library = {
                                vim.env.VIMRUNTIME,
                            },
                        },
                    },
                },
            })

            require("mason-lspconfig").setup({
                ensure_installed = {
                    -- Lua
                    "lua_ls",

                    -- Javascript / Typescript
                    "ts_ls",

                    -- Python
                    "basedpyright",

                    -- C / C++
                    "clangd",

                    -- Go
                    "gopls",

                    -- Rust
                    "rust_analyzer",

                    -- Verilog / SystemVerilog
                    "slang_server",

                    -- Assembly
                    "asm_lsp",

                    -- Web
                    "html",
                    "cssls",
                    "jsonls",
                },

                automatic_enable = true,
            })
        end,
    },
}
