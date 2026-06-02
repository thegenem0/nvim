return {
    "olexsmir/gopher.nvim",
    ft = "go",
    config = function()
        require("gopher").setup({
            ft = { "go" },
            build = function()
                vim.cmd.GoInstallDeps()
            end,
            gotag = {
                transform = "snakecase",
                default_tag = "json",
            },
        })
    end,
}
