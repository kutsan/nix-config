local helpers = require('helpers')
local pill_segment = require('components.pill.pill_segment')
local sketchybar = require('sketchybar')
local styles = require('styles')

---@class components.PillOptions
---@field name string
---@field position sketchybar.Position
---@field theme styles.Theme
---@field update_freq? integer

---@class components.PillProps: components.Props
---@field label? string
---@field icon? string
---@field is_highlighted? boolean

---@class components.Pill: components.Component
---@field render fun(props?: components.PillProps) Nothing hides the pill.

---@class components.SegmentedPillOptions
---@field name string
---@field position sketchybar.Position
---@field theme styles.Theme
---@field segment_count integer

local pill = {}

local padding = styles.spacing.xlarge
local icon_only_padding = styles.spacing.medium
local margin = styles.metrics.item_margin

---@param theme styles.Theme
---@return sketchybar.Background
local function build_background(theme)
	return { color = theme.palette.surface, corner_radius = 13, height = 26 }
end

---@param props? components.PillProps
---@return sketchybar.ItemProperties
local function build_item_properties(props)
	if not props then
		return { drawing = false }
	end

	local is_highlighted = props.is_highlighted == true

	return {
		drawing = true,
		icon = {
			drawing = props.icon ~= nil,
			string = props.icon,
			highlight = is_highlighted,
			padding_left = props.label and padding or icon_only_padding,
			padding_right = props.label and styles.spacing.medium or icon_only_padding,
		},
		label = {
			drawing = props.label ~= nil,
			string = props.label,
			highlight = is_highlighted,
			padding_left = props.icon and 0 or padding,
		},
	}
end

---Adds one item that looks like a pill and stays hidden until it is rendered with props.
---@param options components.PillOptions
---@return components.Pill
function pill.mount(options)
	local item = sketchybar.add('item', options.name, {
		position = options.position,
		drawing = false,
		update_freq = options.update_freq,
		padding_left = margin,
		padding_right = margin,
		background = build_background(options.theme),
		icon = { highlight_color = options.theme.palette.critical },
		label = {
			highlight_color = options.theme.palette.critical,
			padding_right = padding,
		},
	})

	return helpers.build_component(item, build_item_properties) --[[@as components.Pill]]
end

---@param position sketchybar.Position
---@param width integer
---@return sketchybar.ItemProperties
local function build_spacer_properties(position, width)
	return {
		position = position,
		width = width,
		icon = { drawing = false },
		label = { drawing = false },
	}
end

---Adds a pill made of segments, which stand for the spaces from 1 to `segment_count`.
---@param options components.SegmentedPillOptions
---@return components.PillSegment[]
function pill.mount_segmented(options)
	local members = { string.format('/%s\\..*/', options.name) }
	local outer_margin = build_spacer_properties(options.position, margin)
	local inner_padding = build_spacer_properties(options.position, padding - pill_segment.padding)

	---@type components.PillSegment[]
	local pill_segments = {}

	-- The background covers the padding of the items inside, so the margin is two items outside.
	-- Which segments are drawn is not known here, so the padding is two items too.
	sketchybar.add('item', string.format('%s_margin_before', options.name), outer_margin)
	sketchybar.add('item', string.format('%s.padding_before', options.name), inner_padding)

	for space = 1, options.segment_count do
		pill_segments[space] = pill_segment.mount({
			name = string.format('%s.%d', options.name, space),
			position = options.position,
			theme = options.theme,
			space = space,
		})
	end

	sketchybar.add('item', string.format('%s.padding_after', options.name), inner_padding)
	sketchybar.add('item', string.format('%s_margin_after', options.name), outer_margin)

	sketchybar.add('bracket', options.name, members, { background = build_background(options.theme) })

	return pill_segments
end

return pill
