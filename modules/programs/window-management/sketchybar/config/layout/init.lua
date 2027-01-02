local widgets = require('widgets')

-- The widgets at each position, from left to right. `q` and `e` are the positions left and right
-- of the notch.
---@type table<sketchybar.Position, layout.Widget[]>
local entries = {
	left = { widgets.spaces },
	q = { widgets.calendar },
	e = { widgets.battery },
	right = { widgets.keep_awake, widgets.datetime },
}

-- SketchyBar places the items at these positions from right to left.
---@type table<sketchybar.Position, boolean>
local is_placed_from_right = { q = true, right = true }

---@class layout.WidgetProps
---@field position sketchybar.Position
---@field theme styles.Theme

---@alias layout.Widget fun(props: layout.WidgetProps)

---@class layout.Props
---@field theme styles.Theme

local layout = {}

---@param position_widgets layout.Widget[]
---@return layout.Widget[]
local function reverse(position_widgets)
	---@type layout.Widget[]
	local reversed = {}

	for index = #position_widgets, 1, -1 do
		table.insert(reversed, position_widgets[index])
	end

	return reversed
end

---@param props layout.Props
function layout.render(props)
	for position, position_widgets in pairs(entries) do
		local in_placing_order = is_placed_from_right[position] and reverse(position_widgets)
			or position_widgets

		for _, widget in ipairs(in_placing_order) do
			widget({ position = position, theme = props.theme })
		end
	end
end

return layout
