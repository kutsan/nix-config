local nix = require('nix')
local styles = require('styles')

local padding = styles.metrics.bar_padding

---@type sketchybar.Font
local font = { family = nix.font_family, style = 'Regular', size = 14.0 }

---@type sketchybar.Font
local label_font = {
	family = font.family,
	style = font.style,
	size = font.size,
	typographical_width = true,
}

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
		label = { font = label_font, color = theme.palette.content, align = 'center' },
	}
end

return options
