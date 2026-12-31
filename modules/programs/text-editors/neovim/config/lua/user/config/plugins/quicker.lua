local quicker = require('quicker')

---@type quicker.SetupOptions
local opts = {
	keys = {
		{
			'>',
			function()
				quicker.expand({ add_to_existing = true })
			end,
			desc = 'Expand quickfix context',
		},
		{
			'<',
			quicker.collapse,
			desc = 'Collapse quickfix context',
		},
	},
}

quicker.setup(opts)

vim.keymap.set('n', '<Space>q', quicker.toggle, { desc = 'Toggle quickfix' })
