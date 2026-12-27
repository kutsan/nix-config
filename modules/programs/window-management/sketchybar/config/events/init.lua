local sbar = require('sketchybar')
local watch_appearance_change = require('events.appearance_change')
local watch_display_change = require('events.display_change')

---@class events.Properties
---@field main_display? system.MainDisplay Nothing when it could not be read.

local events = {}

---@param properties events.Properties
function events.watch(properties)
	local is_reloading = false

	-- macOS posts the appearance notification several times for one switch, and a second reload
	-- that arrives while the config from the first is still starting leaves that process running.
	local function reload_once()
		if is_reloading then
			return
		end

		is_reloading = true
		sbar.exec('sketchybar --reload')
	end

	watch_appearance_change({ reload = reload_once })
	watch_display_change({ loaded = properties.main_display, reload = reload_once })
end

return events
