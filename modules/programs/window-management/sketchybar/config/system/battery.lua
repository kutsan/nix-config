local sketchybar = require('sketchybar')

---@class system.Battery
---@field percentage integer
---@field is_charging boolean

local battery = {}

local read_command = 'pmset -g batt'

---@param report string What the read command prints.
---@return system.Battery?
local function parse(report)
	local percentage = math.tointeger(tonumber(report:match('(%d+)%%')))

	if not percentage then
		return nil
	end

	return { percentage = percentage, is_charging = report:find('AC Power', 1, true) ~= nil }
end

---@param on_read fun(battery?: system.Battery) Gets nothing when it could not be read.
function battery.read(on_read)
	sketchybar.exec(read_command, function(report, exit_code)
		on_read(exit_code == 0 and type(report) == 'string' and parse(report) or nil)
	end)
end

return battery
