local pill = require('components.pill')
local sbar = require('sketchybar')
local styles = require('styles')

---@class components.IndicatorContent
---@field label string
---@field is_highlighted boolean
---@field icon? string

---@class components.IndicatorProperties
---@field name string The item's name; the part before its dot names the pill.
---@field position sketchybar.Position
---@field icon? string
---@field update_freq integer
---@field events? string[]
---@field command string
---@field view fun(output: string): components.IndicatorContent? Returns nothing to hide the indicator.

local indicator = {}

---@param content? components.IndicatorContent
---@return sketchybar.ItemProperties
local function to_item_properties(content)
	if not content then
		return { drawing = false }
	end

	return {
		drawing = true,
		icon = { string = content.icon, highlight = content.is_highlighted },
		label = { string = content.label, highlight = content.is_highlighted },
	}
end

---An icon and a label in a pill, drawn from what `view` makes of the command's output.
---@param properties components.IndicatorProperties
function indicator.add(properties)
	local item = sbar.add('item', properties.name, {
		position = properties.position,
		drawing = false,
		update_freq = properties.update_freq,
		icon = {
			string = properties.icon,
			highlight_color = styles.palette.critical,
			padding_left = pill.padding,
			padding_right = styles.spacing.small,
		},
		label = {
			highlight_color = styles.palette.critical,
			padding_right = pill.padding,
		},
	})
	local bracket = pill.add(assert(properties.name:match('^[^.]+')))

	---@param output string | table
	---@param exit_code integer
	local function draw(output, exit_code)
		local content = exit_code == 0 and type(output) == 'string' and properties.view(output) or nil

		bracket:set({ drawing = content ~= nil })
		item:set(to_item_properties(content))
	end

	item:subscribe({ 'routine', 'forced', table.unpack(properties.events or {}) }, function()
		sbar.exec(properties.command, draw)
	end)
end

return indicator
