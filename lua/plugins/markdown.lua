return {
	-- {
	-- 	'MeanderingProgrammer/render-markdown.nvim',
	-- 	dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' }, -- if you use the mini.nvim suite
	-- 	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
	-- 	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
	-- 	---@module 'render-markdown'
	-- 	---@type render.md.UserConfig
	-- 	opts = {},
	-- },
	"dhruvasagar/vim-table-mode",
	{
		"epwalsh/obsidian.nvim",
		version = "*", -- recommended, use latest release instead of latest commit
		lazy = true,
		ft = "markdown",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		opts = {
			workspaces = {
				{
					name = "personal",
					path = "/home/ryan/Documents/Obsidian/Personal",
				}
			},
			ui = {
				checkboxes = {
					[" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
					["x"] = { char = "", hl_group = "ObsidianDone" },
					-- [">"] = { char = "", hl_group = "ObsidianRightArrow" },
					-- ["~"] = { char = "󰰱", hl_group = "ObsidianTilde" },
					-- ["!"] = { char = "", hl_group = "ObsidianImportant" },
				}
			}
		},
		keys = {
			{ "<leader>oq", "<cmd>ObsidianQuickSwitch<cr>", desc = "Quick Switch Obsidian notes", mode = "n" },
			{ "<leader>ot", "<cmd>ObsidianToday<cr>",       desc = "Open today's daily note",     mode = "n" },
			{ "<leader>on", "<cmd>ObsidianNew<cr>",         desc = "Open new obsidian note",      mode = "n" },
		}
	}
}
