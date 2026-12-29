local nix = require('nix')
local styles = require('styles')

local padding = styles.metrics.bar_padding
local font = string.format('%s:Regular:14.0', nix.font_family)

local options = {}

---@type sketchybar.BarProperties
options.bar = {
	height = 34,
	notch_display_height = 40,
	padding_left = padding,
	padding_right = padding,
	color = 0x00000000,
}

---@param theme styles.Theme
---@return sketchybar.ItemProperties
function options.build_defaults(theme)
	return {
		icon = { font = font, color = theme.palette.content, align = 'center' },
		label = { font = font, color = theme.palette.content, align = 'center' },
	}
end

return options
