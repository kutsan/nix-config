local components = require('components')
local system = require('system')

local options = {
	lookahead_minutes = 720,
	imminent_minutes = 10,
	started_within_minutes = 5,
}

local seconds_per_minute = 60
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
		local hours = math.floor(minutes / minutes_per_hour)
		local remaining_minutes = minutes % minutes_per_hour

		return remaining_minutes > 0 and string.format('in %dh%02dm', hours, remaining_minutes)
			or string.format('in %dh', hours)
	end

	local days = math.floor(minutes / minutes_per_day)
	local remaining_hours = math.floor(minutes % minutes_per_day / minutes_per_hour)

	return remaining_hours > 0 and string.format('in %dd%dh', days, remaining_hours)
		or string.format('in %dd', days)
end

---@param events system.CalendarEvent[] In order of their start.
---@return system.CalendarEvent?
local function find_next_event(events)
	for _, event in ipairs(events) do
		local is_next = event.seconds_until_start > -options.started_within_minutes * seconds_per_minute
			and event.seconds_until_start <= options.lookahead_minutes * seconds_per_minute

		if is_next then
			return event
		end
	end

	return nil
end

---@type layout.Widget
return function(props)
	local pill = components.pill.mount({
		name = 'calendar',
		position = props.position,
		theme = props.theme,
		update_freq = 60,
	})

	---@param events? system.CalendarEvent[]
	local function render(events)
		local event = events and find_next_event(events)

		if not event then
			pill.render(nil)

			return
		end

		local minutes = math.floor(event.seconds_until_start / seconds_per_minute)

		pill.render({
			icon = calendar_icon,
			label = format_countdown(minutes),
			is_highlighted = minutes <= options.imminent_minutes,
			on_click = event.open,
		})
	end

	pill.subscribe({ 'routine', 'forced' }, function()
		system.calendar.read(render)
	end)
end
