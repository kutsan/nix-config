local sketchybar = require('sketchybar')
local watch_appearance_change = require('events.appearance_change')

---@class events.WatchOptions
---@field theme styles.Theme The theme the bar was rendered with.

local events = {}

---@param options events.WatchOptions
function events.watch(options)
	local is_reloading = false

	-- macOS posts the appearance notification several times for one switch, and a second reload
	-- that arrives while the config from the first is still starting leaves that process running.
	local function reload_once()
		if is_reloading then
			return
		end

		is_reloading = true
		sketchybar.exec('sketchybar --reload')
	end

	watch_appearance_change({ rendered = options.theme.appearance, reload = reload_once })
end

return events
