local indicator = require('components.indicator')

local lookahead_minutes = 720
local imminent_minutes = 15
local minutes_per_hour = 60
local minutes_per_day = 1440
local calendar_icon = '􀉉'

---@param minutes integer
---@return string
local function format_countdown(minutes)
	if minutes <= 0 then
		return 'now'
	end

	if minutes < minutes_per_hour then
		return string.format('in %dm', minutes)
	end

	if minutes < minutes_per_day then
		local remaining_minutes = minutes % minutes_per_hour

		return string.format('in %dh', math.floor(minutes / minutes_per_hour))
			.. (remaining_minutes > 0 and string.format('%02dm', remaining_minutes) or '')
	end

	local remaining_hours = math.floor(minutes % minutes_per_day / minutes_per_hour)

	return string.format('in %dd', math.floor(minutes / minutes_per_day))
		.. (remaining_hours > 0 and string.format('%dh', remaining_hours) or '')
end

---The helper prints the minutes until the next event, a tab, and then the event.
---@param event string
---@return components.IndicatorContent?
local function view(event)
	local minutes = math.tointeger(tonumber(event:match('^(-?%d+)\t')))

	if not minutes then
		return nil
	end

	return {
		label = format_countdown(minutes),
		is_highlighted = minutes <= imminent_minutes,
	}
end

---@type widgets.Widget
return function(position)
	indicator.add({
		name = 'calendar.next',
		position = position,
		icon = calendar_icon,
		update_freq = 60,
		command = 'next-calendar-event ' .. lookahead_minutes,
		view = view,
	})
end
