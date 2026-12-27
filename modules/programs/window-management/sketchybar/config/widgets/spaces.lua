local components = require('components')
local sbar = require('sketchybar')
local styles = require('styles')

-- sketchybar tracks spaces in a 32-bit mask and only draws the ones that exist
local max_space_count = 31

---@type layout.Widget
return function(placement)
	---@type sketchybar.ItemProperties
	local inset = {
		position = placement.position,
		width = components.pill.padding - styles.spacing.medium,
		icon = { drawing = false },
		label = { drawing = false },
	}

	sbar.add('item', 'spaces.inset_left', inset)

	for index = 1, max_space_count do
		local space = sbar.add('space', 'spaces.' .. index, {
			position = placement.position,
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
	components.pill.wrap({ name = 'spaces' })
end
