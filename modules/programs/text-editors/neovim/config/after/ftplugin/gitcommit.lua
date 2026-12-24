local set_undo_ftplugin = require('user.api.options.set_undo_ftplugin').set_undo_ftplugin

set_undo_ftplugin(function()
	vim.wo[0][0].spell = vim.go.spell
end)
