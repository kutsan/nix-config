local pill = require('components.pill')
local sbar = require('sketchybar')
local styles = require('styles')

local space_count = 9

---@type widgets.Widget
return function(position)
	---@type sketchybar.ItemProperties
	local inset = {
		position = position,
		width = pill.padding - styles.spacing.medium,
		icon = { drawing = false },
		label = { drawing = false },
	}

	sbar.add('item', 'spaces.inset_left', inset)

	for index = 1, space_count do
		local space = sbar.add('space', 'spaces.' .. index, {
			position = position,
			space = index,
			icon = {
				string = tostring(index),
				color = styles.palette.content_muted,
				highlight_color = styles.palette.accent,
				padding_left = styles.spacing.medium,
				padding_right = styles.spacing.medium,
			},
			label = { drawing = false },
			click_script = 'yabai --message space --focus ' .. index,
		})

		space:subscribe({ 'space_change', 'forced' }, function(env)
			space:set({ icon = { highlight = env.SELECTED } })
		end)
	end

	sbar.add('item', 'spaces.inset_right', inset)
	pill.add('spaces')
end
