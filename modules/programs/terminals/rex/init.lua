local directions = { h = 'left', j = 'down', k = 'up', l = 'right' }

local function ignore()
	return true
end

rex.bind('shift+cmd+;', 'client.palette.toggle')

rex.bind('shift+cmd+up', 'client.prompt.previous')
rex.bind('shift+cmd+down', 'client.prompt.next')

rex.bind('cmd+z', 'pane.zoom')

rex.unbind('cmd+d')
rex.mode('resize', { exclusive = true })
rex.bind('cmd+r', 'client.mode.enter', { name = 'resize' })

for key, direction in pairs(directions) do
	rex.bind('cmd+' .. key, 'pane.focus', { direction = direction })
	rex.bind('cmd+d>' .. key, 'pane.split', { direction = direction })
	rex.bind('resize/' .. key, 'pane.resize', { direction = direction })
	rex.bind(
		'resize/shift+' .. key,
		'pane.resize',
		{ direction = direction, amount = 15 }
	)
	rex.bind(
		'resize/' .. direction,
		'pane.resize',
		{ direction = direction, amount = 2 }
	)
end

rex.bind('shift+cmd+d', ignore)
rex.bind('cmd+up', ignore)
rex.bind('cmd+down', ignore)
rex.unbind('shift+cmd+p')
rex.unbind('cmd+[')
rex.unbind('cmd+]')
