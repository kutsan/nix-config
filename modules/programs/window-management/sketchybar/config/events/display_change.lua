local sbar = require('sketchybar')
local system = require('system')

---@class events.DisplayChangeProperties
---@field loaded? system.MainDisplay The main display the layout was made for.
---@field reload fun()

---@param properties events.DisplayChangeProperties
return function(properties)
	local loaded = properties.loaded
	local watcher = sbar.add('item', 'main_display', { position = 'left', drawing = false })

	---@param display_list string | table
	local function reload_if_changed(display_list)
		local current = type(display_list) == 'table'
				and system.main_display.parse(display_list, sbar.query('displays'))
			or nil

		if not current then
			return
		end

		if not loaded or current.display ~= loaded.display or current.has_notch ~= loaded.has_notch then
			properties.reload()
		end
	end

	-- sketchybar also sends this event when focus moves to another display
	watcher:subscribe('display_change', function()
		sbar.exec(system.main_display.read_command, reload_if_changed)
	end)
end
