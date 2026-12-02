return {
	{
		"nvim-mini/mini.pick",
		version = "*",
		dependencies = {
			"nvim-mini/mini.extra"
		},
		config = function()
			require("mini.pick").setup({
				options = {
					use_cache = true,
				},
				mappings = {
					choose_marked = "<C-CR>",
				},
			})

			-- vim.keymap.set("n", "<leader>sf", pick_project_files, { desc = "Search files (project, cached)" })
			-- vim.keymap.set("n", "<leader>sf", ":Pick files<CR>", { desc = "Search files (uncached, includes untracked)" })
			-- vim.keymap.set("n", "<leader>sg", ":Pick grep_live<CR>", { desc = "Search live grep" })
			vim.keymap.set("n", "<leader>sh", ":Pick help<CR>", { desc = "Search help" })

			-- vim.keymap.set("n", "<leader>r", function ()
			-- 	MiniExtra.pickers.oldfiles()
			-- end, { desc = "Search [r]ecent files" })

			vim.keymap.set("n", "<leader><CR>", function()
				MiniExtra.pickers.marks({ scope = "global" })
			end, { desc = "Search [m]arks" })

			vim.keymap.set("n", "<leader>:", function()
				MiniExtra.pickers.commands()
			end, { desc = "Search [:] commands" })

			vim.keymap.set("n", "<leader>sb", ":Pick buffers<CR>", { desc = "Search buffers" })
		end,
	},
	{
		"nvim-mini/mini.extra",
		version = "*",
		dependencies = {
			"nvim-mini/mini.files",
		},
		config = function()
			require("mini.extra").setup()

			vim.keymap.set("n", "<leader>sd", function()
				MiniExtra.pickers.diagnostic()
			end, { desc = "Search diagnostics" })

			vim.keymap.set("n", "<leader>sr", function()
				MiniExtra.pickers.lsp({ scope = "references" })
			end, { desc = "Search references under cursor" })

			vim.keymap.set("n", "<leader>sm", function()
				MiniExtra.pickers.marks()
			end, { desc = "Search marks" })

			vim.keymap.set("n", "<leader>sp", function()
				MiniExtra.pickers.registers()
			end, { desc = "Search registers (pastes)" })

			vim.keymap.set("n", "<leader>sG", function()
				MiniExtra.pickers.git_files({ scope = "modified" })
			end, { desc = "Search git files (modified)" })

			vim.keymap.set("n", "<leader>ss", function()
				MiniExtra.pickers.lsp({ scope = "document_symbol" })
			end, { desc = "Search document symbols" })

			vim.keymap.set("n", "<leader>sc", function()
				MiniPick.builtin.files({}, {
					source = {
						cwd = "~/.config/nvim",
					},
				})
			end, { desc = "Open nvim configs with file explorer" })

			vim.keymap.set("n", "<leader>sn", function()
				MiniPick.builtin.files({}, {
					source = {
						cwd = "~/Documents/Obsidian/Personal",
					},
				})
			end, { desc = "Open obsidian notes with file explorer" })
		end,
	},
	-- Package name changed from `fff.nvim` to `fff`. If you installed fff.nvim before, clean with `:Lazy clean`
	{
		'dmtrKovalenko/fff',
		build = function()
			-- downloads a prebuilt binary or falls back to cargo build
			require("fff.download").download_or_build_binary()
		end,
		-- for nixos:
		-- build = "nix run .#release",
		opts = {
			debug = {
				enabled = true,
				show_scores = true,
			},
		},
		lazy = false, -- the plugin lazy-initialises itself
		keys = {
			{ "sf", function() require('fff').find_files() end, desc = 'FFFind files' },
			{ "sg", function() require('fff').live_grep() end,  desc = 'LiFFFe grep' },
			{
				"sz",
				function() require('fff').live_grep({ grep = { modes = { 'fuzzy', 'plain' } } }) end,
				desc = 'Live fffuzy grep',
			},
			{
				"sw",
				function() require('fff').live_grep_under_cursor() end,
				mode = { 'n', 'x' },
				desc = 'Search current word / selection',
			},
		},
		config = function()
			require('fff').setup({
				keymaps = {
					cycle_grep_modes = '<C-c>',
				}
			})
		end
	}
}
