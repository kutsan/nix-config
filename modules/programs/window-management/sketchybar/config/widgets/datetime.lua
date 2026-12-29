local components = require('components')

---@type layout.Widget
return function(props)
	local pill = components.pill.mount({
		name = 'datetime',
		position = props.position,
		theme = props.theme,
		update_freq = 10,
	})

	pill.subscribe({ 'routine', 'forced' }, function()
		-- `os.date` only returns a table for a format that starts with `*t`
		local now = os.date('%a %Y-%m-%d %H:%M') --[[@as string]]

		pill.render({ label = now })
	end)
end
