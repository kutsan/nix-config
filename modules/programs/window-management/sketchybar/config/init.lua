local events = require('events')
local layout = require('layout')
local options = require('options')
local sbar = require('sketchybar')
local system = require('system')

local current_main_display = system.main_display.read()

sbar.begin_config()

sbar.bar(options.bar)
sbar.default(options.defaults)
layout.add({ main_display = current_main_display })
events.watch({ main_display = current_main_display })

sbar.end_config()
sbar.event_loop()
