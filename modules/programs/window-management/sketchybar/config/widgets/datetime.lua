local pill = require('components.pill')
local sbar = require('sketchybar')

---@type widgets.Widget
return function(position)
	local item = sbar.add('item', 'datetime.now', {
		position = position,
		update_freq = 10,
		icon = { drawing = false },
		label = { padding_left = pill.padding, padding_right = pill.padding },
	})

	item:subscribe({ 'routine', 'forced' }, function()
		-- `os.date` only returns a table for a format that starts with `*t`
		item:set({
			label = {
				string = os.date('%a %Y-%m-%d %H:%M') --[[@as string]],
			},
		})
	end)

	pill.add('datetime')
end
