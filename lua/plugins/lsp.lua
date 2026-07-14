return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()
            vim.lsp.config("clangd", {
                capabilities = capabilities,
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--completion-style=detailed",
                    "--header-insertion=iwyu",
                },
            })
            vim.lsp.enable("clangd")
            -- vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
            --     vim.lsp.handlers.signature_help, { border = "rounded" }
            -- )
            local map = vim.keymap.set
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ev)
                    local opts = { buffer = ev.buf }
                    map("n", "gd", vim.lsp.buf.definition, opts)
                    map("n", "gr", vim.lsp.buf.references, opts)
                    map("n", "K", function()
                        vim.lsp.buf.hover({ border = "rounded" }) 
                    end, opts)

                    map("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    map("n", "<leader>ca", vim.lsp.buf.code_action, opts)

                    -- Press Ctrl + k in Insert mode to see the function prototype
                    opts.desc = "Show function prototype"
                    map("i", "<C-K>", function()
                        vim.lsp.buf.signature_help({ border = "rounded" })
                end, opts)
            end,
            })
        end,
    },
}
