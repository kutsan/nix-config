local format_buffer = require('user.api.formatting.format_buffer').format_buffer
local formatters = require('user.config.formatting.formatters')

vim.keymap.set('n', '\\f', function()
	format_buffer({ bufnr = vim.api.nvim_get_current_buf(), formatters = formatters })
end, { desc = 'Format buffer' })
