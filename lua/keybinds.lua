local utils = require("utils")

-- disable defaults
utils.keymap("n", "<Up>", "<Nop>", { desc = "Disable arrow up" })
utils.keymap("n", "<Down>", "<Nop>", { desc = "Disable arrow down" })
utils.keymap("n", "<Left>", "<Nop>", { desc = "Disable arrow left" })
utils.keymap("n", "<Right>", "<Nop>", { desc = "Disable arrow right" })

-- buffers
utils.keymap("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
utils.keymap("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })
utils.keymap("n", "<leader>p", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
utils.keymap("n", "<leader>n", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })

-- trouble.nvim
utils.keymap(
	"n",
	"<leader>ts",
	"<cmd>Trouble symbols toggle pinned=true win.relative=win win.position=right<cr>",
	{ desc = "[T]rouble [S]ymbols" }
)
utils.keymap(
	"n",
	"<leader>tr",
	"<cmd>Trouble diagnostics toggle filter.buf=0 focus=true<cr>",
	{ desc = "[Tr]rouble Diagnostics" }
)

-- misc
utils.keymap("n", "<leader>ch", "<cmd>nohl<cr>", { desc = "Clear highlights" })
utils.keymap("n", "x", '"_x', { desc = "Delete char without copy" })

-- fat-finger aliases
vim.cmd([[
command! W write
command! Q quit
command! Wq write | quit
command! WQ write | quit
]])
