local components = require('components')
local sbar = require('sketchybar')

local options = {
	lookahead_minutes = 720,
	imminent_minutes = 10,
	started_within_minutes = 5,
}

local seconds_per_minute = 60
local minutes_per_hour = 60
local minutes_per_day = 1440
local calendar_icon = '􀉉'
local read_command = string.format(
	'macos-query calendar next-event --lookahead-minutes %d --started-within-minutes %d',
	options.lookahead_minutes,
	options.started_within_minutes
)

---@class widgets.NextEvent
---@field startAt integer

---@class widgets.NextEventQuery
---@field nextEvent? widgets.NextEvent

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

---@param query widgets.NextEventQuery What the read command prints.
---@param now integer
---@return components.PillContent?
local function describe_next_event(query, now)
	if not query.nextEvent then
		return nil
	end

	local minutes = math.floor((query.nextEvent.startAt - now) / seconds_per_minute)

	return {
		icon = calendar_icon,
		label = format_countdown(minutes),
		is_highlighted = minutes <= options.imminent_minutes,
	}
end

---@type layout.Widget
return function(placement)
	local item = components.pill.add({
		name = 'calendar',
		position = placement.position,
		display = placement.display,
		update_freq = 60,
		has_icon = true,
		has_margin = true,
	})

	---@param query string | table
	---@param exit_code integer
	local function draw(query, exit_code)
		local content = exit_code == 0
				and type(query) == 'table'
				and describe_next_event(query, os.time())
			or nil

		item:set(components.pill.build_properties(content))
	end

	item:subscribe({ 'routine', 'forced' }, function()
		sbar.exec(read_command, draw)
	end)
end
