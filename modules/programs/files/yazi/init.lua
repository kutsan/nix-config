require('session'):setup({
	sync_yanked = true,
})

require('git'):setup({
	order = 1500,
})

require('zoxide'):setup({
	update_db = true,
})

require('folder-rules'):setup()
