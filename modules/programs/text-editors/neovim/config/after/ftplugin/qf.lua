local set_undo_ftplugin = require('user.api.options.set_undo_ftplugin').set_undo_ftplugin

set_undo_ftplugin(function()
	-- An empty local value follows the global one.
	vim.wo[0][0].statusline = ''
end)
