local flash = require('flash')

---@type Flash.Config
local opts = {
	search = {
		multi_window = false,
	},
	modes = {
		char = {
			char_actions = function()
				return {
					[';'] = 'next',
					[','] = 'prev',
				}
			end,
			highlight = {
				backdrop = false,
			},
		},
	},
	highlight = {
		backdrop = false,
	},
	prompt = {
		enabled = false,
	},
}

flash.setup(opts)

vim.keymap.set({ 'n', 'x', 'o' }, '<C-/>', flash.jump, { desc = 'Flash jump' })
