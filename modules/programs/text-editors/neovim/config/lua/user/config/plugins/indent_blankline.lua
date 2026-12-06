local ibl = require('ibl')

local opts = {
	indent = {
		char = '│',
		tab_char = '│',
	},
	scope = {
		enabled = false,
	},
	exclude = {
		filetypes = { 'bigfile' },
	},
}

ibl.setup(opts)
