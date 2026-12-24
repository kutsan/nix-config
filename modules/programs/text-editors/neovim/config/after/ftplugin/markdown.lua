local set_undo_ftplugin = require('user.api.options.set_undo_ftplugin').set_undo_ftplugin

set_undo_ftplugin(function()
	vim.wo[0][0].number = vim.go.number
	vim.wo[0][0].relativenumber = vim.go.relativenumber
	vim.wo[0][0].wrap = vim.go.wrap
end)
