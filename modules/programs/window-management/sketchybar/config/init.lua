local events = require('events')
local options = require('options')
local sbar = require('sketchybar')
local widgets = require('widgets')

sbar.begin_config()

sbar.bar(options.bar)
sbar.default(options.defaults)
widgets.add()
events.watch()

sbar.end_config()
sbar.event_loop()
