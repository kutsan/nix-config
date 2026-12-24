local set_undo_ftplugin = require('user.api.options.set_undo_ftplugin').set_undo_ftplugin

set_undo_ftplugin(function()
	vim.wo[0][0].foldmethod = vim.go.foldmethod
	vim.b.completion = nil
	vim.b.miniindentscope_disable = nil
end)
