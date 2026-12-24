local tiny_cmdline = require('tiny-cmdline')

-- The type describes the resolved config, where every field is required.
---@diagnostic disable-next-line: missing-fields
tiny_cmdline.setup({
	position = {
		x = '50%',
		y = '10%',
	},
	on_reposition = tiny_cmdline.adapters.blink,
})
