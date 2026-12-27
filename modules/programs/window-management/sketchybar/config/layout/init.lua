local widgets = require('widgets')

-- `q` and `e` are the positions left and right of the notch.
---@type layout.Entry[]
local entries = {
	{ widget = widgets.spaces, position = 'left', display = 'all' },
	{ widget = widgets.calendar, position = 'q', display = 'main' },
	{ widget = widgets.battery, position = 'e', display = 'main' },
	{ widget = widgets.datetime, position = 'right', display = 'all' },
}

---@class layout.Entry
---@field widget layout.Widget
---@field position sketchybar.Position
---@field display 'all' | 'main'

---@class layout.Placement
---@field position sketchybar.Position
---@field display? integer

---@alias layout.Widget fun(placement: layout.Placement)

---@class layout.Properties
---@field main_display? system.MainDisplay Nothing when it could not be read.

local layout = {}

---@param entry layout.Entry
---@param main_display? system.MainDisplay
---@return layout.Placement
local function place(entry, main_display)
	if entry.display == 'all' or not main_display then
		return { position = entry.position }
	end

	local is_beside_notch = entry.position == 'q' or entry.position == 'e'

	return {
		position = is_beside_notch and not main_display.has_notch and 'center' or entry.position,
		display = main_display.display,
	}
end

---@param properties layout.Properties
function layout.add(properties)
	for _, entry in ipairs(entries) do
		entry.widget(place(entry, properties.main_display))
	end
end

return layout
