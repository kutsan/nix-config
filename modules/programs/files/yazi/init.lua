local folder_rules = require('folder-rules')
local git = require('git')
local session = require('session')
local zoxide = require('zoxide')

session:setup({
	sync_yanked = true,
})

git:setup({
	order = 1500,
})

zoxide:setup({
	update_db = true,
})

folder_rules:setup()
