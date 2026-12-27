local appearance = require('styles.appearance')
local sbar = require('sketchybar')
local styles = require('styles')

return function()
	-- macOS posts this notification whenever it switches between light and dark
	sbar.add('event', 'appearance_change', 'AppleInterfaceThemeChangedNotification')

	local watcher = sbar.add('item', 'appearance', { position = 'left', drawing = false })
	local is_reloading = false

	---@param interface_style string | table
	local function reload_once_if_changed(interface_style)
		local is_unchanged = type(interface_style) == 'string'
			and appearance.parse(interface_style) == styles.appearance

		-- macOS posts the notification several times for one switch, and a second reload that
		-- arrives while the config from the first is still starting leaves that process running.
		if is_unchanged or is_reloading then
			return
		end

		is_reloading = true
		sbar.exec('sketchybar --reload')
	end

	watcher:subscribe('appearance_change', function()
		sbar.exec(appearance.read_command, reload_once_if_changed)
	end)
end
