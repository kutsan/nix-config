local cursortab = require('cursortab')
local nix = require('user.nix')

local opts = {
	contribute_data = false,
	keymaps = {
		accept = false,
		partial_accept = false,
	},
	ui = {
		completions = {
			addition_style = 'highlight',
		},
		jump = {
			symbol = '',
			text = '',
			show_distance = true,
		},
	},
	behavior = {
		enabled_modes = { 'insert', 'normal' },
		cursor_prediction = {
			enabled = true,
		},
	},
	provider = {
		type = nix.edit_prediction_model.prompt_format,
		url = nix.edit_prediction_model.url,
		model = nix.edit_prediction_model.name,
	},
}

cursortab.setup(opts)

vim.keymap.set(
	{ 'i', 'n' },
	'<M-;>',
	cursortab.accept,
	{ desc = 'Accept or jump' }
)
vim.keymap.set(
	{ 'i', 'n' },
	"<M-'>",
	cursortab.partial_accept,
	{ desc = 'Accept next word or line' }
)
vim.keymap.set('n', 'coa', cursortab.toggle, { desc = 'Toggle cursortab' })
