local generate_foldtext = require('user.api.options.generate_foldtext').generate_foldtext

vim.o.foldmethod = 'indent' -- Fold by indentation level.
vim.o.foldnestmax = 4 -- Nest folds at most 4 levels deep.
vim.o.foldlevelstart = 99 -- Open every file with all folds open.
vim.o.foldopen = { -- Commands that open a closed fold under the cursor.
	'hor', -- Horizontal movements, like l, w and fx.
	'mark', -- Jumping to a mark, like 'm and Ctrl-O.
	'percent', -- The % key.
	'quickfix', -- Quickfix commands, like :cn and :make.
	'tag', -- Jumping to a tag, like :ta and Ctrl-T.
	'undo', -- Undo and redo.
}
vim.o.foldtext = generate_foldtext -- Show closed folds with custom text.
