return {
    {
        'mason-org/mason.nvim',
        opts = {},
    },
    {
        'neovim/nvim-lspconfig',
        config = function()
            vim.lsp.config('lua_ls', {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { 'vim' }
                        },
                    }
                }
            });
            vim.api.nvim_create_autocmd("BufWritePre", {
                pattern = "*",
                callback = function()
                    vim.lsp.buf.format {
                        filter = function(client)
                            return client.name ~= "ts_ls"
                        end
                    }
                end,
            })
        end,
        dependencies = {
            {
                'mason-org/mason-lspconfig.nvim',
                opts = {},
            },
        }
    },
    {
        'nvimtools/none-ls.nvim',
        config = function()
            local null_ls = require('null-ls')
            null_ls.setup({
                sources = {
                    require("none-ls.diagnostics.eslint_d"),
                    require("none-ls.formatting.eslint_d"),
                },
            })
        end,
        dependencies = {
            "nvimtools/none-ls-extras.nvim",
        },
    },
    --[[
    {
        "copilotlsp-nvim/copilot-lsp",
        config = function()
            vim.g.copilot_nes_debounce = 500
            vim.lsp.enable("copilot_ls")
            vim.keymap.set("n", "<tab>", function()
                local bufnr = vim.api.nvim_get_current_buf()
                local state = vim.b[bufnr].nes_state
                if state then
                    local _ = require("copilot-lsp.nes").walk_cursor_start_edit()
                        or (
                            require("copilot-lsp.nes").apply_pending_nes()
                            and require("copilot-lsp.nes").walk_cursor_end_edit()
                        )
                    return nil
                else
                    return "<C-i>"
                end
            end, { desc = "Accept Copilot NES suggestion", expr = true })
        end,
    }
]]
}
