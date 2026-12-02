return {
	{
		'MeanderingProgrammer/render-markdown.nvim',
		dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {},
	},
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
				}
			}
		},
		keys = {
			{ "<leader>oq", "<cmd>ObsidianQuickSwitch<cr>", desc = "Quick Switch Obsidian notes", mode = "n" },
			{ "<leader>ot", "<cmd>ObsidianToday<cr>",       desc = "Open today's daily note",     mode = "n" },
			{ "<leader>on", "<cmd>ObsidianNew<cr>",         desc = "Open new obsidian note",      mode = "n" },
		}
	},
	"dhruvasagar/vim-table-mode"
}
