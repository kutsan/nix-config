local sbar = require('sketchybar')
local styles = require('styles')

local pill = {}

pill.padding = styles.spacing.large

---Draws one rounded background behind every item whose name starts with `name` and a dot.
---@param name string
---@return sketchybar.Item
function pill.add(name)
	return sbar.add('bracket', name, { '/' .. name .. '\\..*/' }, {
		background = { color = styles.palette.surface, corner_radius = 13, height = 26 },
	})
end

return pill
