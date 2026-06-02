local utils = require("utils")

return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = { "BufReadPost", "BufNewFile" },
  
  config = function()
    require('todo-comments').setup {
      highlight = {
        pattern = [[.*<(KEYWORDS)%(\([^)]*\))?\s*:]],
        keyword = "fg",
        after = "fg",
      },
      search = {
        pattern = [[\b(KEYWORDS)(\([^)]*\))?:]],
      }
    }

    utils.keymap('n', '<leader>ft', "<CMD>TodoTelescope<CR>", { desc = '[F]ind [T]odos' })
  end
}

