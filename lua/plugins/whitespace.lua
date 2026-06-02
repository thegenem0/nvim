local utils = require("utils")

return {
    'mcauley-penney/visual-whitespace.nvim',
    config = function()
        local whitespace = require('visual-whitespace')
        utils.keymap('n', '<leader>tw', whitespace.toggle, { desc = 'Toggle Whitespace' })
    end,
    event = "ModeChanged *:[vV\22]",
    opts = {},
}
