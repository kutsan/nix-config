local set_undo_ftplugin = require('user.api.options.set_undo_ftplugin').set_undo_ftplugin

set_undo_ftplugin(function()
	vim.bo.commentstring = vim.go.commentstring
end)
