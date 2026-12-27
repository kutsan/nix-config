---@meta sketchybar

---@alias sketchybar.Position 'left' | 'right' | 'center' | 'q' | 'e'

---@class sketchybar.Text
---@field string? string
---@field drawing? boolean
---@field color? integer
---@field highlight_color? integer
---@field highlight? boolean | string
---@field font? string
---@field align? 'left' | 'center' | 'right'
---@field padding_left? integer
---@field padding_right? integer

---@class sketchybar.Background
---@field color? integer
---@field corner_radius? integer
---@field height? integer

---@class sketchybar.ItemProperties
---@field position? sketchybar.Position
---@field display? integer
---@field drawing? boolean
---@field width? integer
---@field space? integer
---@field update_freq? integer
---@field click_script? string
---@field padding_left? integer
---@field padding_right? integer
---@field icon? sketchybar.Text
---@field label? sketchybar.Text
---@field background? sketchybar.Background

---@class sketchybar.BarProperties
---@field height? integer
---@field notch_display_height? integer
---@field padding_left? integer
---@field padding_right? integer
---@field color? integer

---@class sketchybar.Display
---@field ['arrangement-id'] integer
---@field DirectDisplayID integer

---@class sketchybar.Environment
---@field SELECTED? string

---@class sketchybar.Item
local Item = {}

---@param properties sketchybar.ItemProperties
function Item:set(properties) end

---@param events string | string[]
---@param callback fun(env: sketchybar.Environment)
function Item:subscribe(events, callback) end

---@class sketchybar
local sketchybar = {}

function sketchybar.begin_config() end

function sketchybar.end_config() end

function sketchybar.event_loop() end

---@param properties sketchybar.BarProperties
function sketchybar.bar(properties) end

---@param properties sketchybar.ItemProperties
function sketchybar.default(properties) end

---@param kind 'item' | 'space'
---@param name string
---@param properties sketchybar.ItemProperties
---@return sketchybar.Item
---@overload fun(kind: 'bracket', name: string, members: string[], properties: sketchybar.ItemProperties): sketchybar.Item
---@overload fun(kind: 'event', name: string, notification?: string)
function sketchybar.add(kind, name, properties) end

---Nothing comes back when sketchybar does not answer.
---@param domain 'displays'
---@return sketchybar.Display[]?
function sketchybar.query(domain) end

---Only a JSON array or object comes back as a table; any other output is a string.
---@param command string
---@param callback? fun(result: string | table, exit_code: integer)
function sketchybar.exec(command, callback) end

return sketchybar
