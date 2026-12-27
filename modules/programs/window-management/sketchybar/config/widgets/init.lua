local battery = require('widgets.battery')
local calendar = require('widgets.calendar')
local datetime = require('widgets.datetime')
local spacer = require('widgets.spacer')
local spaces = require('widgets.spaces')

---@alias widgets.Widget fun(position: sketchybar.Position)

-- `q` and `e` are the positions left and right of the notch
---@type { add: widgets.Widget, position: sketchybar.Position }[]
local layout = {
	{ add = spaces, position = 'left' },
	{ add = spacer, position = 'q' },
	{ add = calendar, position = 'q' },
	{ add = spacer, position = 'e' },
	{ add = battery, position = 'e' },
	{ add = datetime, position = 'right' },
}

local widgets = {}

function widgets.add()
	for _, entry in ipairs(layout) do
		entry.add(entry.position)
	end
end

return widgets
