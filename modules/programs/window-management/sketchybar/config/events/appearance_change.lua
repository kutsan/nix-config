local sketchybar = require('sketchybar')
local system = require('system')

---@class events.AppearanceChangeOptions
---@field rendered system.Appearance The appearance the bar was rendered for.
---@field reload fun()

---@param options events.AppearanceChangeOptions
return function(options)
	-- macOS posts this notification whenever it switches between light and dark
	sketchybar.add('event', 'appearance_change', 'AppleInterfaceThemeChangedNotification')

	local watcher = sketchybar.add('item', 'appearance', { position = 'left', drawing = false })

	---@param appearance? system.Appearance
	local function reload_if_changed(appearance)
		if appearance ~= options.rendered then
			options.reload()
		end
	end

	watcher:subscribe('appearance_change', function()
		system.appearance.read(reload_if_changed)
	end)
end
