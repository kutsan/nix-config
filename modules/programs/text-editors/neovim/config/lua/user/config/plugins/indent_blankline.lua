local ibl = require('ibl')

---@type ibl.config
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
