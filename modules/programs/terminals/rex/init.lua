local directions = { h = 'left', j = 'down', k = 'up', l = 'right' }

---@return boolean
local function ignore()
	return true
end

-- Common keybindings
rex.bind('shift+cmd+;', 'client.palette.toggle')

-- Session keybindings
rex.bind('shift+cmd+k', 'session.switch')
rex.bind('shift+cmd+r', 'session.refresh')

-- Prompt navigation keybindings
rex.bind('shift+cmd+up', 'client.prompt.previous')
rex.bind('shift+cmd+down', 'client.prompt.next')

-- Split navigation keybindings
rex.bind('cmd+z', 'pane.zoom')
for key, direction in pairs(directions) do
	rex.bind('cmd+' .. key, 'pane.focus', { direction = direction })
end

-- Split management keybindings
rex.unbind('cmd+d')
for key, direction in pairs(directions) do
	rex.bind('cmd+d>' .. key, 'pane.split', { direction = direction })
end

-- Resize splits keybindings
rex.mode('resize', { exclusive = true })
for key, direction in pairs(directions) do
	rex.bind('resize/' .. key, 'pane.resize', { direction = direction })
	rex.bind('resize/shift+' .. key, 'pane.resize', { direction = direction, amount = 15 })
	rex.bind('resize/' .. direction, 'pane.resize', { direction = direction, amount = 2 })
end
rex.bind('cmd+r', 'client.mode.enter', { name = 'resize' })

-- Scrollback navigation keybindings
-- `copy` is the mode of the built-in copy mode, which binds the other keys.
rex.bind('copy/d', 'pane.copy_mode.move', { to = 'half_page_down' })
rex.bind('copy/u', 'pane.copy_mode.move', { to = 'half_page_up' })
rex.bind('copy/[', 'client.prompt.previous')
rex.bind('copy/]', 'client.prompt.next')
rex.bind('copy/i', 'pane.copy_mode.exit')
rex.bind('copy/cmd+c', 'pane.copy')
rex.bind('cmd+escape', 'pane.copy_mode.enter')

-- Disable default keybindings
rex.bind('shift+cmd+d', ignore)
rex.bind('shift+cmd+left', ignore)
rex.bind('shift+cmd+right', ignore)
rex.bind('cmd+up', ignore)
rex.bind('cmd+down', ignore)
rex.unbind('shift+cmd+p')
rex.unbind('cmd+[')
rex.unbind('cmd+]')
