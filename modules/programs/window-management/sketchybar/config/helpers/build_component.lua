---@class components.Props
---@field on_click? fun()

---@class components.Component
---@field subscribe fun(events: string | string[], callback: fun(env: sketchybar.Environment))

---Gives an item what every component returns: it is rendered with props, and a click runs the
---`on_click` of the props it was last rendered with.
---@param item sketchybar.Item
---@param build_item_properties fun(props?: components.Props): sketchybar.ItemProperties
---@return components.Component
return function(item, build_item_properties)
	---@type fun()?
	local on_click

	item:subscribe('mouse.clicked', function()
		if on_click then
			on_click()
		end
	end)

	---@param props? components.Props
	local function render(props)
		on_click = props and props.on_click
		item:set(build_item_properties(props))
	end

	---@param events string | string[]
	---@param callback fun(env: sketchybar.Environment)
	local function subscribe(events, callback)
		item:subscribe(events, callback)
	end

	return { render = render, subscribe = subscribe }
end
