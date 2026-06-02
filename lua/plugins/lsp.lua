-- LSP Configuration & Plugins
return {
    "mason-org/mason.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog", "LspInstall", "LspUninstall" },
    dependencies = {
        "neovim/nvim-lspconfig",
        "mason-org/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
        "stevearc/conform.nvim",
    },

    config = function()
        local cmp = require("cmp")
        local cmp_lsp = require("cmp_nvim_lsp")
        local conform = require("conform")

        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities()
        )

        require("fidget").setup()
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = { "lua_ls", "eslint", "ts_ls", "gopls" },
        })

        -- Configure LSP servers using vim.lsp.config (Neovim 0.11+)
        vim.lsp.config("*", {
            capabilities = capabilities,
        })

        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            root_markers = {
                ".luarc.json",
                ".luarc.jsonc",
                ".luacheckrc",
                ".stylua.toml",
                "stylua.toml",
                "selene.toml",
                ".git",
            },
            settings = {
                Lua = {
                    runtime = { version = "Lua 5.1" },
                    diagnostics = {
                        globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
                    },
                },
            },
        })

        vim.lsp.config("eslint", {
            capabilities = capabilities,
            root_markers = {
                "eslint.config.js",
                "eslint.config.mjs",
                ".eslintrc.js",
                ".eslintrc.cjs",
                ".eslintrc.json",
                "package.json",
                "tsconfig.json",
                ".git",
            },
            root_dir = function(bufnr, on_dir)
                local root = vim.fs.root(bufnr, {
                    "eslint.config.js",
                    "eslint.config.mjs",
                    ".eslintrc.js",
                    ".eslintrc.cjs",
                    ".eslintrc.json",
                    "package.json",
                    ".git",
                })
                if root then
                    on_dir(root)
                end
            end,
            settings = {
                workingDirectory = { mode = "auto" },
            },
        })

        vim.lsp.config("ts_ls", {
            capabilities = capabilities,
            cmd = { "typescript-language-server", "--stdio" },
            filetypes = {
                "javascript",
                "javascriptreact",
                "typescript",
                "typescriptreact",
            },
            root_dir = function(bufnr, on_dir)
                local root = vim.fs.root(bufnr, {
                    "tsconfig.json",
                    "jsconfig.json",
                    "package.json",
                    ".git",
                })
                if root then
                    on_dir(root)
                end
            end,
        })

        vim.lsp.config("zls", {
            filetypes = { "zig" },
            root_markers = { "build.zig" },
            settings = {
                zls = {
                    enable_build_on_save = true,
                },
            },
        })

        -- ESLint fix on save
        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = { "*.js", "*.jsx", "*.ts", "*.tsx" },
            callback = function()
                vim.cmd("silent! EslintFixAll")
            end,
        })

        -- Conform formatting
        conform.setup({
            formatters_by_ft = {
                python = { "ruff_format" },
            },

            linters_by_ft = {
                python = { "mypy" },
            },
        })

        vim.api.nvim_create_autocmd("BufWritePre", {
            callback = function(args)
                conform.format({
                    bufnr = args.buf,
                    lsp_fallback = true,
                    quiet = true,
                })
            end,
        })

        cmp.setup({
            snippet = {
                expand = function(args)
                    require("luasnip").lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-j>"] = cmp.mapping.select_next_item(),
                ["<C-k>"] = cmp.mapping.select_prev_item(),
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<CR>"] = cmp.mapping.confirm({
                    behavior = cmp.ConfirmBehavior.Replace,
                    select = true,
                }),
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" },
                { name = "luasnip" },
            }, {
                { name = "buffer" },
            }),
        })

        vim.diagnostic.config({
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end,
}
