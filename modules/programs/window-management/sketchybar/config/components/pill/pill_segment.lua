local helpers = require('helpers')
local sketchybar = require('sketchybar')
local styles = require('styles')

---@class components.PillSegmentOptions
---@field name string
---@field position sketchybar.Position
---@field theme styles.Theme
---@field space integer The space it stands for, which is where sketchybar draws it.

---@class components.PillSegmentProps: components.Props
---@field label string
---@field is_selected? boolean

---@class components.PillSegment: components.Component
---@field render fun(props: components.PillSegmentProps)

local pill_segment = {}

-- Half of the distance between the labels of two segments
pill_segment.padding = styles.spacing.small

---@param props components.PillSegmentProps
---@return sketchybar.ItemProperties
local function build_item_properties(props)
	return { icon = { string = props.label, highlight = props.is_selected == true } }
end

---Adds one part of a segmented pill.
---@param options components.PillSegmentOptions
---@return components.PillSegment
function pill_segment.mount(options)
	local item = sketchybar.add('space', options.name, {
		position = options.position,
		space = options.space,
		icon = {
			color = options.theme.palette.content_muted,
			highlight_color = options.theme.palette.accent,
			padding_left = pill_segment.padding,
			padding_right = pill_segment.padding,
		},
		label = { drawing = false },
	})

	return helpers.build_component(item, build_item_properties) --[[@as components.PillSegment]]
end

return pill_segment
