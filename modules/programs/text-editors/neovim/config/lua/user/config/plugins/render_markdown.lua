local render_markdown = require('render-markdown')

---@type render.md.UserConfig
local opts = {
	latex = {
		enabled = false,
	},
}

render_markdown.setup(opts)
