local sbar = require('sketchybar')
local styles = require('styles')

---@type widgets.Widget
return function(position)
	sbar.add('item', 'spacer.' .. position, {
		position = position,
		width = math.floor(styles.spacing.small / 2),
		icon = { drawing = false },
		label = { drawing = false },
	})
end
