local nix = require('nix')
local styles = require('styles')

local font = nix.font_family .. ':Regular:14.0'

---@type sketchybar.ItemProperties
return {
	icon = { font = font, color = styles.palette.content, align = 'center' },
	label = { font = font, color = styles.palette.content, align = 'center' },
}
