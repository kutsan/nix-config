local mini_hipatterns = require('mini.hipatterns')

local opts = {
	highlighters = {
		hex_color = mini_hipatterns.gen_highlighter.hex_color({
			style = 'inline',
			inline_text = ' ',
		}),
	},
}

mini_hipatterns.setup(opts)
