local utils = require("utils")

return {
    'nvimdev/lspsaga.nvim',
    event = "LspAttach",
    config = function()
        require('lspsaga').setup({})
        utils.keymap('n', '<leader>ca', "<cmd>Lspsaga code_action<cr>", { desc = 'Code actions' })
        utils.keymap('n', 'K', "<cmd>Lspsaga hover_doc<cr>", { desc = 'Hover doc' })
        utils.keymap('n', '<leader>cd', "<cmd>Lspsaga peek_definition<cr>", { desc = 'Check definition' })
        utils.keymap('n', '<leader>gd', "<cmd>lua vim.lsp.buf.definition()<cr>", { desc = 'Goto definition' })
        utils.keymap('n', '<leader>rn', "<cmd>Lspsaga rename<cr>", { desc = 'Rename' })
        utils.keymap('n', '<leader>co', "<cmd>Lspsaga outline<cr>", { desc = 'Outline' })
        utils.keymap('n', 'N', "<cmd>Lspsaga diagnostic_jump_next<cr>", { desc = 'Next diagnostic' })
        utils.keymap('n', 'P', "<cmd>Lspsaga diagnostic_jump_prev<cr>", { desc = 'Prev diagnostic' })
        utils.keymap('n', '<leader>fm', "<cmd>lua vim.lsp.buf.format()<cr>", { desc = 'Format buf' })
    end,
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons',
    }
}
