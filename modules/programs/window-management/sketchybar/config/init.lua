local events = require('events')
local layout = require('layout')
local options = require('options')
local sketchybar = require('sketchybar')
local styles = require('styles')
local system = require('system')

local theme = styles.themes[system.appearance.read_sync()]

sketchybar.begin_config()

sketchybar.bar(options.bar)
sketchybar.default(options.build_defaults(theme))
layout.render({ theme = theme })
events.watch({ theme = theme })

sketchybar.end_config()
sketchybar.event_loop()
