local keymap = vim.keymap

keymap.set('c', '<C-j>', '<Down>', { desc = 'Next command in history' })
keymap.set('c', '<C-k>', '<Up>', { desc = 'Previous command in history' })

keymap.set(
	'c',
	';s',
	'substitute/\\v//gc<Left><Left><Left><Left>',
	{ desc = "Substitute command in 'very magic' mode" }
)

keymap.set('c', ';g', 'global/\\v/<Left>', { desc = "Global command in 'very magic' mode" })

keymap.set(
	'c',
	';r',
	'substitute/<C-r>=@/<CR>//gce<Left><Left><Left><Left>',
	{ desc = 'Replace the last search pattern' }
)
keymap.set(
	'c',
	';R',
	'cdo substitute/<C-r>=@/<CR>//gce<Left><Left><Left><Left>',
	{ desc = 'Replace the last search pattern across the quickfix list' }
)
