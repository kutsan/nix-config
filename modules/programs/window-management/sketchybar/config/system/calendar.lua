local sketchybar = require('sketchybar')

---@class system.CalendarAttendee
---@field status string
---@field isCurrentUser boolean

---@class system.CalendarRecord
---@field id string
---@field startDate string A UTC time such as `2026-12-29T08:30:00Z`.
---@field status string
---@field attendees? system.CalendarAttendee[]

---@class system.CalendarEvent
---@field seconds_until_start integer Negative once the event has started.
---@field open fun() Shows the event in Calendar.

local calendar = {}

-- `today+2` is the midnight after tomorrow, so the range always covers the next 24 hours
local read_command =
	'ical-guy events --from now --to today+2 --exclude-all-day --group-by none --format json'

---Reads the fields of a UTC time as local ones, which is enough to compare two UTC times.
---@param utc_time string
---@return integer?
local function parse_utc_time(utc_time)
	local year, month, day, hour, minute, second =
		utc_time:match('^(%d+)-(%d+)-(%d+)T(%d+):(%d+):(%d+)Z$')

	if not (year and month and day and hour and minute and second) then
		return nil
	end

	return os.time({
		year = year,
		month = month,
		day = day,
		hour = hour,
		min = minute,
		sec = second,
		isdst = false,
	})
end

---@param record system.CalendarRecord
---@return boolean
local function is_attending(record)
	if record.status == 'canceled' then
		return false
	end

	for _, attendee in ipairs(record.attendees or {}) do
		if attendee.isCurrentUser and attendee.status == 'declined' then
			return false
		end
	end

	return true
end

---@param record system.CalendarRecord
---@return string
local function build_open_command(record)
	-- With its start time in front, Calendar shows this occurrence of a repeating event
	local start = record.startDate:gsub('[-:]', '')

	-- An id can come from an invitation, so only what is safe in a link and in quotes stays as it is
	local id = record.id:gsub('[^A-Za-z0-9%-%._~:@]', function(character)
		return string.format('%%%02X', character:byte())
	end)

	return string.format("open 'ical://ekevent/%s/%s?method=show&options=more'", start, id)
end

---@param records system.CalendarRecord[] What the read command prints, in order of their start.
---@param now integer
---@return system.CalendarEvent[] events The ones the user attends, in the same order.
local function parse(records, now)
	local utc_now = os.time(os.date('!*t', now) --[[@as osdateparam]])

	---@type system.CalendarEvent[]
	local events = {}

	for _, record in ipairs(records) do
		local start = parse_utc_time(record.startDate)

		if start and is_attending(record) then
			table.insert(events, {
				seconds_until_start = start - utc_now,
				open = function()
					sketchybar.exec(build_open_command(record))
				end,
			})
		end
	end

	return events
end

---@param on_read fun(events?: system.CalendarEvent[]) Gets nothing when they could not be read.
function calendar.read(on_read)
	sketchybar.exec(read_command, function(records, exit_code)
		on_read(exit_code == 0 and type(records) == 'table' and parse(records, os.time()) or nil)
	end)
end

return calendar
