vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.wrap = false
vim.opt.swapfile = false
vim.g.mapleader = " "
vim.g.have_nerd_font = true
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.conceallevel = 1

vim.keymap.set("n", "<leader>cr", ":w<CR>:restart<CR>", { desc = "save file and restart nvim" })
-- vim.keymap.set('n', '<leader>so', ':update<CR> :so<CR>', { desc = 'Source current file' })
vim.keymap.set("n", "<leader>w", ":write<CR>")
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set({ "n", "v" }, "<leader>p", '"0p', { desc = "Paste from the register 0 (yank register)" })
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format buffer" })

vim.keymap.set("n", "<leader>qc", "<cmd>cclose<cr>", { desc = "Close quickfix list" })
vim.keymap.set("n", "<leader>qo", "<cmd>copen<cr>", { desc = "Open quickfix list" })
vim.keymap.set("n", "<leader>qn", "<cmd>cnext<cr>", { desc = "Next in quickfix list" })
vim.keymap.set("n", "<leader>qp", "<cmd>cprev<cr>", { desc = "Prev in quick fix list" })

vim.keymap.set(
	"n",
	"<leader>yp",
	'<cmd>let @+ = expand("%:p")<CR>',
	{ desc = "Yank path of current file to system clipboard" }
)

vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Set wrap true on markdowon file
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*.md",
	desc = "Set text wrap to true when opening .md files",
	group = vim.api.nvim_create_augroup("MarkdownWrap", { clear = true }),
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
	end,
})


vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim",  name = "catppuccin" },
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
	"https://github.com/echasnovski/mini.icons",
	"https://github.com/nvim-mini/mini.files",
	"https://github.com/nvim-mini/mini.extra",
	"https://github.com/nvim-mini/mini.pick",
	"https://github.com/nvim-mini/mini.cmdline",
	"https://github.com/dmtrKovalenko/fff",
	"https://github.com/nvim-mini/mini.diff",
	"https://github.com/nvim-mini/mini-git",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/nvim-mini/mini.statusline",

	--- lsp
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/antosha417/nvim-lsp-file-operations",
	"https://github.com/nvim-mini/mini.completion",

	-- markdown
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/epwalsh/obsidian.nvim",

	"nvim-treesitter/nvim-treesitter",

	"https://github.com/nvim-mini/mini.clue",
	"https://github.com/folke/twilight.nvim",
	"https://github.com/nvim-mini/mini.starter"
})


require("mini.icons").setup()
vim.cmd.colorscheme "rose-pine"

require('mini.files').setup()
vim.keymap.set('n', '-', ":lua MiniFiles.open(vim.api.nvim_buf_get_name(0), true)<CR>",
	{ desc = "Open file explorer" })


require("mini.extra").setup()
require("mini.pick").setup({
	options = {
		use_cache = true,
	},
	mappings = {
		choose_marked = "<C-CR>",
	},
})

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
	MiniPick.builtin.files({}, { source = { cwd = "~/.config/nvim" } })
end, { desc = "Open nvim configs with file explorer" })

vim.keymap.set("n", "<leader>sn", function()
	MiniPick.builtin.files({}, {
		source = {
			cwd = "~/Documents/Obsidian/Personal",
		},
	})
end, { desc = "Open obsidian notes with file explorer" })

vim.keymap.set("n", "<leader>sh", ":Pick help<CR>", { desc = "Search help" })

vim.keymap.set("n", "<leader><CR>", function()
	MiniExtra.pickers.marks({ scope = "global" })
end, { desc = "Search [m]arks" })

vim.keymap.set("n", "<leader>:", function()
	MiniExtra.pickers.commands()
end, { desc = "Search [:] commands" })

vim.keymap.set("n", "<leader>sb", ":Pick buffers<CR>", { desc = "Search buffers" })


--- FFF picker

vim.api.nvim_create_autocmd('PackChanged', {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'fff' and (kind == 'install' or kind == 'update') then
			if not ev.data.active then vim.cmd.packadd('fff') end
			require('fff.download').download_or_build_binary()
		end
	end,
})

vim.g.fff = {
	lazy_sync = true,
	-- debug = { enabled = true, show_scores = true },
}


vim.keymap.set("n", "<leader>sf", function()
	require("fff").find_files()
end, { desc = "FFFind files" })
vim.keymap.set("n", "<leader>sg", function()
	require("fff").live_grep()
end, { desc = "LiFFFe grep" })
vim.keymap.set("n", "<leader>sz", function()
	require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } })
end, { desc = "Live fffuzy grep" })
vim.keymap.set("n", "<leader>sw", function()
	require("fff").live_grep_under_cursor()
end, { desc = "Search current word / selection" })

require('mini.cmdline').setup()

require("mini.diff").setup()

-- git integration
require('mini.git').setup()
require('gitsigns').setup()
local gitsigns = require('gitsigns')
vim.keymap.set("n", "<leader>gn", function()
	gitsigns.nav_hunk('next')
end, { buffer = bufnr, desc = "Next git hunk" })
vim.keymap.set("n", "<leader>gp", function()
	gitsigns.nav_hunk('prev')
end, { buffer = bufnr, desc = "Previous git hunk" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gitsigns preview_hunk<cr>",
	{ buffer = bufnr, desc = "Previous git hunk" })
vim.keymap.set("n", "<leader>gq", "<cmd>Gitsigns setqflist all<cr>",
	{ buffer = bufnr, desc = "Open quickfix with git changes" })
vim.keymap.set("n", "<leader>gs", "<cmd>Gitsigns preview_hunk<cr>",
	{ buffer = bufnr, desc = "Show change at git hunk" })
vim.keymap.set("n", "<leader>gb", "<cmd>Gitsigns blame<cr>",
	{ buffer = bufnr, desc = "Toggle git blame side buffer" })

-- bar
require("mini.statusline").setup()

require("mason").setup()
local capabilities = vim.lsp.protocol.make_client_capabilities()
local opts = { noremap = true, silent = true }
local on_attach = function(_, bufnr)
	local keymap = vim.keymap
	opts.buffer = bufnr

	opts.desc = "Show LSP definitions"
	keymap.set("n", "gd", function()
		MiniExtra.pickers.lsp({ scope = "definition" })
	end, opts)

	opts.desc = "Show LSP references"
	vim.keymap.set("n", "<leader>gr", function()
		MiniExtra.pickers.lsp({ scope = "references" })
	end, opts)

	opts.desc = "Show LSP implementation"
	vim.keymap.set("n", "gi", function()
		MiniExtra.pickers.lsp({ scope = "implementation" })
	end, opts)

	opts.desc = "Show LSP code actions"
	keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

	opts.desc = "Smart rename"
	keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

	opts.desc = "Show buffer diagnostics"
	vim.keymap.set("n", "<leader>sd", function()
		MiniExtra.pickers.diagnostic()
	end, opts)

	opts.desc = "Go to previous diagnostic"
	keymap.set("n", "[d", function()
		vim.diagnostic.jump({ count = -1 })
		vim.cmd("normal! zz")
	end, opts)

	opts.desc = "Go to next diagnostic"
	keymap.set("n", "]d", function()
		vim.diagnostic.jump({ count = 1 })
		vim.cmd("normal! zz")
	end, opts)

	opts.desc = "Show documentation for what is under cursor"
	keymap.set("n", "K", vim.lsp.buf.hover, opts)

	opts.desc = "Restart LSP"
	keymap.set("n", "<leader>rl", ":LspRestart | LspStart<CR>", opts)
end

local servers = {
	clangd = {},
	lua_ls = {
		runtime = {
			version = "LuaJIT",
		},
		diagnostics = {
			globals = { "vim" },
		},
		workspace = {
			checkThirdParty = false,
			library = vim.api.nvim_get_runtime_file("", true),
		},
		settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
    },
  },
	},
	kotlin_lsp = {},
}

local ensure_installed = vim.tbl_keys(servers)
require("mason-tool-installer").setup({ ensure_installed = ensure_installed })
require("mason-lspconfig").setup({
	ensure_installed = {}, -- explicitly set to an empty table (Kickstart populates installs via mason-tool-installer)
	automatic_installation = false,
	handlers = {
		function(server_name)
			local server = servers[server_name] or {}
			server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
			server.on_attach = on_attach
			vim.lsp.config(server_name, server)
			vim.lsp.enable(server_name)
		end,
	},
})

-- vim.lsp.config("sourcekit", {
-- 	capabilities = capabilities,
-- 	on_attach = on_attach,
-- 	filetypes = { "swift", "objc", "objcpp" },
-- 	root_markers = { "WORKSPACE", ".bsp", "Package.swift" },
-- 	cmd = { "/home/ryan/.local/share/swiftly/bin/sourcekit-lsp" },
-- })
-- vim.lsp.enable("sourcekit")

require("mini.completion").setup()


--- Markdown
require("render-markdown").setup()

require("obsidian").setup({
	workspaces = {
		{
			name = "personal",
			path = "~/Documents/Obsidian/Personal",
		},
	},
	ui = {
		checkboxes = {
			[" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
			["x"] = { char = "", hl_group = "ObsidianDone" },
		}
	}

})

vim.keymap.set("n", "<leader>oq", "<cmd>ObsidianQuickSwitch<cr>", { desc = "Open obsidian quickswitcher" })
vim.keymap.set("n", "<leader>ot", "<cmd>ObsidianToday<cr>", { desc = "Open today's daily note" })
vim.keymap.set("n", "<leader>on", "<cmd>ObsidianNew<cr>", { desc = "Open new obsidian note" })

require("nvim-treesitter").install({
	"c",
	"lua",
	"vim",
	"vimdoc",
	"query",
	"markdown",
	"markdown_inline",
	"tsx",
	"javascript",
	"html",
	"css",
	"swift",
})

local miniclue = require('mini.clue')
miniclue.setup({
	window = {
		delay = 200
	},
	triggers = {
		-- Leader triggers
		{ mode = { 'n', 'x' }, keys = '<Leader>' },

		-- `[` and `]` keys
		{ mode = 'n',          keys = '[' },
		{ mode = 'n',          keys = ']' },

		-- Built-in completion
		{ mode = 'i',          keys = '<C-x>' },

		-- `g` key
		{ mode = { 'n', 'x' }, keys = 'g' },

		-- Marks
		{ mode = { 'n', 'x' }, keys = "'" },
		{ mode = { 'n', 'x' }, keys = '`' },

		-- Registers
		{ mode = { 'n', 'x' }, keys = '"' },
		{ mode = { 'i', 'c' }, keys = '<C-r>' },

		-- Window commands
		{ mode = 'n',          keys = '<C-w>' },

		-- `z` key
		{ mode = { 'n', 'x' }, keys = 'z' },
	},

	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
})


require("twilight").setup()

local starter = require("mini.starter")
starter.setup({
	items = {
		{ name = "Files", action = function() require('fff').find_files() end, section = "Builtin actions" },
		{ name = "Grep",  action = function() require('fff').live_grep() end,  section = "Builtin actions" },
		starter.sections.recent_files(5, true, true),
		starter.sections.builtin_actions(),
	},
	content_hooks = {
		starter.gen_hook.adding_bullet(),
		starter.gen_hook.aligning("center", "center"),
	},
})
