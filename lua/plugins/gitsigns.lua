return {
	{ 'nvim-mini/mini-git', version = false, config = function() require('mini.git').setup() end },
	{
		"lewis6991/gitsigns.nvim",
		config = function()
			require('gitsigns').setup {
				signs                        = {
					add          = { text = '┃' },
					change       = { text = '┃' },
					delete       = { text = '_' },
					topdelete    = { text = '‾' },
					changedelete = { text = '~' },
					untracked    = { text = '┆' },
				},
				signs_staged                 = {
					add          = { text = '┃' },
					change       = { text = '┃' },
					delete       = { text = '_' },
					topdelete    = { text = '‾' },
					changedelete = { text = '~' },
					untracked    = { text = '┆' },
				},
				signs_staged_enable          = true,
				signcolumn                   = true, -- Toggle with `:Gitsigns toggle_signs`
				numhl                        = false, -- Toggle with `:Gitsigns toggle_numhl`
				linehl                       = false, -- Toggle with `:Gitsigns toggle_linehl`
				word_diff                    = false, -- Toggle with `:Gitsigns toggle_word_diff`
				watch_gitdir                 = {
					follow_files = true
				},
				auto_attach                  = true,
				attach_to_untracked          = false,
				current_line_blame           = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
				current_line_blame_opts      = {
					virt_text = true,
					virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
					delay = 1000,
					ignore_whitespace = false,
					virt_text_priority = 100,
					use_focus = true,
				},
				current_line_blame_formatter = '<author>, <author_time:%R> - <summary>',
				blame_formatter              = nil, -- Use default
				sign_priority                = 6,
				update_debounce              = 100,
				status_formatter             = nil, -- Use default
				max_file_length              = 40000, -- Disable if file is longer than this (in lines)
				preview_config               = {
					-- Options passed to nvim_open_win
					style = 'minimal',
					relative = 'cursor',
					row = 0,
					col = 1
				},
				on_attach = function(bufnr)
					local gitsigns = require('gitsigns')
					vim.keymap.set("n", "<leader>gn", function()
						gitsigns.nav_hunk('next')
					end, { buffer = bufnr, desc = "Next git hunk" })
					vim.keymap.set("n", "<leader>gp", function()
						gitsigns.nav_hunk('prev')
					end, { buffer = bufnr, desc = "Previous git hunk" })
					vim.keymap.set("n", "<leader>gd", "<cmd>Gitsigns preview_hunk<cr>", { buffer = bufnr, desc = "Previous git hunk" })
					vim.keymap.set("n", "<leader>gq", "<cmd>Gitsigns setqflist all<cr>", { buffer = bufnr, desc = "Open quickfix with git changes" })
					vim.keymap.set("n", "<leader>gs", "<cmd>Gitsigns preview_hunk<cr>",
						{ buffer = bufnr, desc = "Show change at git hunk" })
					vim.keymap.set("n", "<leader>gb", "<cmd>Gitsigns blame<cr>",
						{ buffer = bufnr, desc = "Toggle git blame side buffer" })
				end,
			}
		end
	}
}
