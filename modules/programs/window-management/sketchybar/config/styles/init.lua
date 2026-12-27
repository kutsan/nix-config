local appearance = require('styles.appearance')

local current_appearance = appearance.current()

---@class styles.Palette
---@field surface integer
---@field content integer
---@field content_muted integer
---@field accent integer
---@field critical integer

---@class styles.Spacing
---@field small integer
---@field medium integer
---@field large integer

---@class styles.Style
---@field appearance styles.Appearance
---@field palette styles.Palette
---@field spacing styles.Spacing

---@type table<styles.Appearance, styles.Palette>
local palettes = {
	dark = {
		surface = 0xff121212,
		content = 0xffe4e4e4,
		content_muted = 0xff7a7a7a,
		accent = 0xffffffff,
		critical = 0xffd75f5f,
	},
	light = {
		surface = 0xffededed,
		content = 0xff1b1b1b,
		content_muted = 0xff6e6e6e,
		accent = 0xff000000,
		critical = 0xffbc2f2f,
	},
}

---@type styles.Spacing
local spacing = { small = 4, medium = 8, large = 12 }

---@type styles.Style
return {
	appearance = current_appearance,
	palette = palettes[current_appearance],
	spacing = spacing,
}
