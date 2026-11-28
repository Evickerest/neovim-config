-- Copyright (c) 2020-2021 IGI-111
-- MIT license, see LICENSE for more details.
-- stylua: ignore
-- Altered from https://github.com/nvim-lualine/lualine.nvim/blob/master/lua/lualine/themes/palenight.lua
local colors = {
	vertsplit      = '#181A1F',
	special_grey   = '#3B4048',
	menu_grey      = '#3E4452',
	cursor_grey    = '#2C323C',
	gutter_fg_grey = '#4B5263',
	blue           = '#82b1ff',
	dark_red       = '#BE5046',
	white          = '#ffffff',
	green          = '#C3E88D',
	purple         = '#c792ea',
	yellow         = '#ffcb6b',
	light_red      = '#ff869a',
	red            = '#ff5370',
	dark_yellow    = '#F78C6C',
	cyan           = '#89DDFF',
	comment_grey   = '#697098',
	black          = '#292D3E',
	transparent    = 'None'
}

local theme = {
	normal = {
		a = { fg = colors.black, bg = colors.purple, gui = 'bold' },
		b = { fg = colors.purple, bg = colors.menu_grey },
		c = { fg = colors.white, bg = colors.transparent },
	},
	insert = {
		a = { fg = colors.black, bg = colors.blue, gui = 'bold' },
		b = { fg = colors.blue, bg = colors.menu_grey },
	},
	visual = {
		a = { fg = colors.black, bg = colors.cyan, gui = 'bold' },
		b = { fg = colors.cyan, bg = colors.menu_grey },
	},
	replace = {
		a = { fg = colors.black, bg = colors.green, gui = 'bold' },
		b = { fg = colors.green, bg = colors.menu_grey },
	},
	inactive = {
		a = { fg = colors.black, bg = colors.menu_grey, gui = 'bold' },
		b = { fg = colors.black, bg = colors.menu_grey },
		c = { fg = colors.black, bg = colors.menu_grey },
	},
}

require('lualine').setup({
	options = {
		icons_enabled = true,
		theme = theme,
		component_separators = "",
		section_separators = "",
	},
	sections = {
		lualine_a = { 'mode' },
		lualine_b = { 'branch', 'diff', 'diagnostics' },
		lualine_c = { 'filename' },
		lualine_x = {},
		lualine_y = {},
		lualine_z = {}
	}
})

-- Prevent non-active windows from being non-transparent
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		-- Clear background on non-current windows (or set a specific color)
		vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE", ctermbg = "NONE" })
	end,
})

-- LDKJfsdlfjsdlfk
vim.cmd.colorscheme "catppuccin-mocha"
vim.api.nvim_set_hl(0, "Normal", { bg = "None" })
vim.api.nvim_set_hl(0, "Comment", { fg = "#989898" })
vim.api.nvim_set_hl(0, "LineNr", { fg = "Gold" })
vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "White" })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "White" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = "None" })
