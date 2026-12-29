local widgets = require('widgets')

-- `q` and `e` are the positions left and right of the notch.
---@type layout.Entry[]
local entries = {
	{ widget = widgets.spaces, position = 'left' },
	{ widget = widgets.calendar, position = 'q' },
	{ widget = widgets.battery, position = 'e' },
	{ widget = widgets.datetime, position = 'right' },
}

---@class layout.Entry
---@field widget layout.Widget
---@field position sketchybar.Position

---@class layout.WidgetProps
---@field position sketchybar.Position
---@field theme styles.Theme

---@alias layout.Widget fun(props: layout.WidgetProps)

---@class layout.Props
---@field theme styles.Theme

local layout = {}

---@param props layout.Props
function layout.render(props)
	for _, entry in ipairs(entries) do
		entry.widget({ position = entry.position, theme = props.theme })
	end
end

return layout
