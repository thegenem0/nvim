return {
    "xiyaowong/transparent.nvim",
    config = function()
        require('transparent').setup({
            extra_groups = {
                "help",
                "terminal",
                "dashboard"
            }
        })

        require("transparent").clear_prefix("NeoTree")
        require("transparent").clear_prefix("Trouble")
        require("transparent").clear_prefix("BufferLine")
    end
}
