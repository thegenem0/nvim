return {
    'nvim-telescope/telescope.nvim', tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    cmd = "Telescope",
    keys = {
        { '<leader>fr', function() require('telescope.builtin').oldfiles() end, desc = '[?] Find recently opened files' },
        { '<leader>ff', function() require('telescope.builtin').find_files() end, desc = '[F]ind [F]iles' },
        { '<leader>fs', function() require('telescope.builtin').live_grep() end, desc = '[F]ind [S]trings' },
        { '<leader>fd', function() require('telescope.builtin').diagnostics() end, desc = '[F]ind [D]iagnostics' },
    },
    config = function()
        require('telescope').setup {
            defaults = {
                mappings = {
                    i = {
                        ['<C-j>'] = require('telescope.actions').move_selection_next,
                        ['<C-k>'] = require('telescope.actions').move_selection_previous,
                        ['<C-u>'] = false,
                        ['<C-d>'] = false,
                    },
                },
            }
        }
    end
}
