return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = 'main',
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require 'nvim-treesitter.config'.setup {
				-- A list of parser names, or "all" (the listed parsers MUST always be installed)
				ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "tsx", "javascript", "html", "css", "swift" },
				sync_install = false,
				auto_install = true,
				highlight = {
					enable = true,
				}
			}
		end
	}
}
