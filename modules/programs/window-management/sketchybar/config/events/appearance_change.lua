local sbar = require('sketchybar')

return function()
	-- macOS posts this notification whenever it switches between light and dark
	sbar.add('event', 'appearance_change', 'AppleInterfaceThemeChangedNotification')

	local watcher = sbar.add('item', 'appearance', { position = 'left', drawing = false })

	watcher:subscribe('appearance_change', function()
		sbar.exec('sketchybar --reload')
	end)
end
