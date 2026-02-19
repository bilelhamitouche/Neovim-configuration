local themes = {
	dracula = {
		type = "dark",
		name = "dracula",
	},
	gruvbox_dark = {
		type = "dark",
		name = "gruvbox",
	},
	gruvbox_light = {
		type = "light",
		name = "gruvbox",
	},
	monokai = {
		type = "dark",
		name = "monokai-pro-classic",
	},
	monokai_pro = {
		type = "dark",
		name = "monokai-pro",
	},
	nord = {
		type = "dark",
		name = "nord",
	},
	one_dark = {
		type = "dark",
		name = "onedark",
	},
	palenight = {
		type = "dark",
		name = "palenight",
	},
	solarized_dark = {
		type = "dark",
		name = "solarized",
	},
	solarized_light = {
		type = "light",
		name = "solarized",
	},
}

local current_theme = themes.one_dark

vim.o.background = current_theme.type
vim.cmd("colorscheme " .. current_theme.name)
