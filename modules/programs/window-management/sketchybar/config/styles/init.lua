---@class styles.Palette
---@field surface integer
---@field content integer
---@field content_muted integer
---@field accent integer
---@field critical integer

---@class styles.Spacing
---@field xxsmall integer
---@field xsmall integer
---@field small integer
---@field medium integer
---@field large integer
---@field xlarge integer

---@class styles.Metrics
---@field item_margin integer
---@field bar_padding integer

---@class styles.Theme
---@field appearance system.Appearance
---@field palette styles.Palette

---@class styles.Styles
---@field spacing styles.Spacing
---@field metrics styles.Metrics
---@field themes table<system.Appearance, styles.Theme>

---@type styles.Spacing
local spacing = {
	xxsmall = 2,
	xsmall = 4,
	small = 6,
	medium = 8,
	large = 10,
	xlarge = 12,
}

-- Half of the gap between two items, which every item carries on both sides
local item_margin = spacing.xxsmall

-- What one sees between the sides of the display and the outermost items
local visible_padding = spacing.large

---@type styles.Metrics
local metrics = {
	item_margin = item_margin,
	bar_padding = visible_padding - item_margin,
}

---@type table<system.Appearance, styles.Theme>
local themes = {
	dark = {
		appearance = 'dark',
		palette = {
			surface = 0xff121212,
			content = 0xffe4e4e4,
			content_muted = 0xff7a7a7a,
			accent = 0xffffffff,
			critical = 0xffd75f5f,
		},
	},
	light = {
		appearance = 'light',
		palette = {
			surface = 0xffededed,
			content = 0xff1b1b1b,
			content_muted = 0xff6e6e6e,
			accent = 0xff000000,
			critical = 0xffbc2f2f,
		},
	},
}

---@type styles.Styles
return {
	spacing = spacing,
	metrics = metrics,
	themes = themes,
}
