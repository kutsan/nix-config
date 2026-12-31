vim.o.number = true -- Show line numbers.
vim.o.cursorline = true -- Highlight the line the cursor is on.
vim.o.guicursor = 'n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t:block-TermCursor' -- The default, without the blink in terminal mode.
vim.o.signcolumn = 'yes:1' -- Always show a sign column, one sign wide.
vim.o.foldcolumn = '1' -- Always show a fold column, one cell wide.
vim.o.statuscolumn = '%C %l%s' -- Show the fold column, a space, the line number, then signs next to the text.
vim.o.laststatus = 0 -- Don't show a status line on the last window.
vim.o.statusline = ' ' -- Leave the status lines of other split windows blank.
vim.o.fillchars = { -- Characters that fill empty parts of the screen.
	fold = ' ', -- After the text of a closed fold.
	foldopen = '', -- The first line of an open fold. U+F47C
	foldclose = '', -- A closed fold. U+F460
	foldsep = ' ', -- The other lines of an open fold.
	foldinner = ' ', -- In place of the level of a nested fold.
	diff = ' ', -- Deleted lines in diff mode.
	eob = ' ', -- Empty lines after the end of the buffer.
}
vim.o.list = true -- Show invisible characters as set in 'listchars'.
vim.o.listchars = { -- How invisible characters are shown.
	tab = '▏ ', -- A tab, as a thin bar.
	nbsp = '␣', -- A non-breaking space.
	extends = '·', -- More text past the right edge, when 'wrap' is off.
	precedes = '·', -- More text past the left edge.
}
vim.o.wrap = false -- Don't wrap long lines.
vim.o.linebreak = true -- When wrapping, break lines at characters in 'breakat', like spaces.
vim.o.breakindent = true -- When wrapping, indent wrapped lines like the line they continue.
