return {
	{
		"nvim-mini/mini.statusline",
		version = "*",
		dependencies = {
			"nvim-mini/mini.icons",
			"nvim-mini/mini.diff",
			"lewis6991/gitsigns.nvim",
		},
		config = function()
			require('mini.diff').setup()
			require("mini.statusline").setup()
		end,
	},
}
