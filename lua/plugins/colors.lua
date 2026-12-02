return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			vim.cmd("colorscheme catppuccin")
		end,
	},
	{ "sainnhe/gruvbox-material", priority = 1000 },
	{
		"https://github.com/echasnovski/mini.icons",
		config = function()
			require("mini.icons").setup()
		end,
	},
	-- { "RedsXDD/neopywal.nvim", 
	-- config = function() 
	-- 	vim.cmd("colorscheme neopywal")
	-- end 
	-- }
}
