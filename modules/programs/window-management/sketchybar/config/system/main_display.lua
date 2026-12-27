local command = require('system.command')
local json = require('dkjson')
local sbar = require('sketchybar')

---@class system.MainDisplay
---@field display integer
---@field has_notch boolean

---@class system.Display
---@field id integer
---@field isMain boolean
---@field hasNotch boolean

---@class system.DisplayList
---@field displays? system.Display[]

local main_display = {}

main_display.read_command = 'macos-query display list 2>/dev/null'

---@param display_list system.DisplayList What the read command prints.
---@param bar_displays? sketchybar.Display[] What sketchybar reports for the same displays.
---@return system.MainDisplay?
function main_display.parse(display_list, bar_displays)
	for _, display in ipairs(display_list.displays or {}) do
		for _, bar_display in ipairs(bar_displays or {}) do
			local is_main = display.isMain and bar_display.DirectDisplayID == display.id

			if is_main and display.hasNotch ~= nil then
				return { display = bar_display['arrangement-id'], has_notch = display.hasNotch }
			end
		end
	end

	return nil
end

---Blocks while it runs, so it is only for startup, before the event loop.
---@return system.MainDisplay?
function main_display.read()
	local display_list = json.decode(command.read_output(main_display.read_command) or '')

	if type(display_list) ~= 'table' then
		return nil
	end

	return main_display.parse(display_list, sbar.query('displays'))
end

return main_display
