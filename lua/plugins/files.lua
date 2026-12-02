return {
	{
		'nvim-mini/mini.files',
		version = '*',
		config = function()
			require('mini.files').setup()
			vim.keymap.set('n', '-', ":lua MiniFiles.open()<CR>",
				{ desc = "Open file explorer" })
		end
	},
}
