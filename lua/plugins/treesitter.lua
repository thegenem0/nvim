return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            install_dir = vim.fn.stdpath("data") .. "/site",
        })

        require("nvim-treesitter").install({
            "bash",
            "html",
            "javascript",
            "json",
            "lua",
            "luadoc",
            "luap",
            "markdown",
            "markdown_inline",
            "regex",
            "tsx",
            "typescript",
            "yaml",
            "go",
            "python",
        })

        -- Highlighting
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "bash",
                "html",
                "javascript",
                "json",
                "lua",
                "markdown",
                "tsx",
                "typescript",
                "yaml",
                "go",
                "python",
            },
            callback = function()
                vim.treesitter.start()
            end,
        })

        -- Indentation (experimental)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "bash",
                "html",
                "javascript",
                "json",
                "lua",
                "markdown",
                "tsx",
                "typescript",
                "yaml",
                "go",
                "python",
            },
            callback = function()
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
