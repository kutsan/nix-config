vim.o.ignorecase = true -- Ignore case in searches.
vim.o.smartcase = true -- Match case when the search has an uppercase letter.
vim.o.hlsearch = false -- Don't highlight all matches.
vim.o.grepprg = 'grep ' -- Program and flags for :grep.
	.. '--line-number '
	.. '--binary-file="without-match" '
	.. '--no-messages '
	.. '--recursive '
	.. '--exclude-dir={.git,node_modules} '
	.. '--extended-regexp'
vim.o.grepformat = '%f:%l:%c:%m,%f:%l:%m' -- How to read the output of :grep.
