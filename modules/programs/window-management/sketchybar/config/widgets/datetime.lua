local components = require('components')

---@type layout.Widget
return function(placement)
	local item = components.pill.add({
		name = 'datetime',
		position = placement.position,
		update_freq = 10,
	})

	item:subscribe({ 'routine', 'forced' }, function()
		-- `os.date` only returns a table for a format that starts with `*t`
		local now = os.date('%a %Y-%m-%d %H:%M') --[[@as string]]

		item:set(components.pill.build_properties({ label = now }))
	end)
end
