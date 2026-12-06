local mini_indentscope = require('mini.indentscope')

local opts = {
	options = {
		indent_at_cursor = false,
	},
	symbol = '│',
	draw = {
		animation = mini_indentscope.gen_animation.none(),
		--- @param scope table
		--- @return boolean
		predicate = function(scope)
			return vim.api.nvim_buf_is_valid(scope.buf_id)
				and vim.bo[scope.buf_id].buftype == ''
				and not scope.body.is_incomplete
		end,
	},
}

mini_indentscope.setup(opts)
