return {
	"folke/lazydev.nvim",
	ft = "lua",
	enabled = false, -- Disabled due to Neovim 0.12-dev compatibility issue
	opts = {
		library = {
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
		},
	},
}
