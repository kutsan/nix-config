local sbar = require('sketchybar')
local styles = require('styles')

---@class components.PillProperties
---@field name string
---@field position sketchybar.Position
---@field display? integer
---@field update_freq? integer
---@field has_icon? boolean
---@field has_margin? boolean

---@class components.PillContent
---@field label string
---@field icon? string
---@field is_highlighted? boolean

---@class components.PillWrapProperties
---@field name string Every item whose name starts with it and a dot is inside the pill.

local pill = {}

pill.padding = styles.spacing.large

---@type sketchybar.Background
local background = { color = styles.palette.surface, corner_radius = 13, height = 26 }

-- Half of the gap between two pills, which a pill with a margin carries on both sides
local margin = styles.spacing.small

---Adds one item that looks like a pill and stays hidden until it gets content.
---@param properties components.PillProperties
---@return sketchybar.Item
function pill.add(properties)
	local outer_padding = properties.has_margin and margin or nil

	return sbar.add('item', properties.name, {
		position = properties.position,
		display = properties.display,
		drawing = false,
		update_freq = properties.update_freq,
		padding_left = outer_padding,
		padding_right = outer_padding,
		background = background,
		icon = properties.has_icon and {
			highlight_color = styles.palette.critical,
			padding_left = pill.padding,
			padding_right = styles.spacing.medium,
		} or { drawing = false },
		label = {
			highlight_color = styles.palette.critical,
			padding_left = not properties.has_icon and pill.padding or nil,
			padding_right = pill.padding,
		},
	})
end

---@param content? components.PillContent Nothing hides the pill.
---@return sketchybar.ItemProperties
function pill.build_properties(content)
	if not content then
		return { drawing = false }
	end

	return {
		drawing = true,
		icon = { string = content.icon, highlight = content.is_highlighted },
		label = { string = content.label, highlight = content.is_highlighted },
	}
end

---Draws one rounded background behind a group of items.
---@param properties components.PillWrapProperties
function pill.wrap(properties)
	local members = { '/' .. properties.name .. '\\..*/' }

	sbar.add('bracket', properties.name, members, { background = background })
end

return pill
