local function setup()
	local download_dir = os.getenv('XDG_DOWNLOAD_DIR')
	local download_url = download_dir and Url(download_dir)

	ps.sub('cd', function()
		local cwd = cx.active.current.cwd

		if download_url and cwd == download_url then
			ya.emit('sort', { 'btime', reverse = true, dir_first = false })
		else
			ya.emit('sort', { 'natural', reverse = false, dir_first = true })
		end
	end)
end

return { setup = setup }
