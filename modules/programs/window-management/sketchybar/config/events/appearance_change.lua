local sbar = require('sketchybar')
local styles = require('styles')
local system = require('system')

---@class events.AppearanceChangeProperties
---@field reload fun()

---@param properties events.AppearanceChangeProperties
return function(properties)
	-- macOS posts this notification whenever it switches between light and dark
	sbar.add('event', 'appearance_change', 'AppleInterfaceThemeChangedNotification')

	local watcher = sbar.add('item', 'appearance', { position = 'left', drawing = false })

	---@param interface_style string | table
	local function reload_if_changed(interface_style)
		local is_unchanged = type(interface_style) == 'string'
			and system.appearance.parse(interface_style) == styles.appearance

		if not is_unchanged then
			properties.reload()
		end
	end

	watcher:subscribe('appearance_change', function()
		sbar.exec(system.appearance.read_command, reload_if_changed)
	end)
end
