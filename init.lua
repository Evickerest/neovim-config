vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.winborder = "rounded"
vim.opt.laststatus = 3
vim.g.mapleader = " "

vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<c-_>", "gcc", { remap = true })
vim.keymap.set("v", "<c-_>", "gc", { remap = true })
vim.keymap.set("n", "<leader>h", vim.cmd.noh)
vim.keymap.set("n", "<leader>p", vim.cmd.Neotree)
vim.keymap.set("n", "<leader>s", vim.cmd.split)
vim.keymap.set("n", "<leader>v", vim.cmd.vsplit)
vim.keymap.set("n", "<C-Up>", "<cmd>horizontal resize +1,<cr>")
vim.keymap.set("n", "<C-Down>", "<cmd>horizontal resize -1,<cr>")
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize +1,<cr>")
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize -1,<cr>")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<leader>l", "<cmd>lua vim.diagnostic.setloclist()<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])

-- For my fat fingers
vim.cmd.cabb "W w"
vim.cmd.cabb "Q q"
vim.cmd.cabb "WQ wq"
vim.cmd.cabb "wQ wq"
vim.cmd.cabb "Wq wq"

-- Packages
vim.pack.add({
	"https://github.com/catppuccin/nvim",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/stevearc/conform.nvim",
	{
		src = "https://github.com/saghen/blink.cmp",
		name = "blink.cmp",
		version = "v1.8.0"
	},
	{
		src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
		version = vim.version.range('3')
	},
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/mfussenegger/nvim-dap",
	"https://github.com/alessandropietrobelli/dotnet-tree.nvim",
	"https://github.com/nvim-neotest/nvim-nio",
	"https://github.com/rcarriga/nvim-dap-ui"
})

require("themes.main")
require("plugins.conform")
require("plugins.blink")
require("plugins.neo-tree")
require("plugins.nvim-dap")

vim.lsp.enable({
	"lua_ls",
	"angularls",
	"ts_ls",
	"cssls",
	"clangd",
	"rust_analyzer",
	"ols",
	"tinymist",
	"roslyn_ls"
})

vim.diagnostic.config({
	virtual_lines = false,
	underline = true
})
