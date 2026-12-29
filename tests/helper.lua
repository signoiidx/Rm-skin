-- Shared by the tests. Loads the skin with a fake main_state.
local M = {options = {}, numbers = {}, events = {}, count = 0, failed = 0}

M.THRESHOLD = "Fast/Slow Threshold : Custom Value (ms, +/- from Default)"
M.SPLIT = "Fast/Slow Key & Scratch"

package.loaded.main_state = {
	option = function(id) return M.options[id] or false end,
	number = function(id) return M.numbers[id] or 0 end,
	event_index = function(id) return M.events[id] or 0 end,
	float_number = function() return 0 end,
	text = function() return "" end,
	timer = function() return 0 end,
	gauge_type = function() return 0 end,
	offset = function() return {x = 0, y = 0, w = 0, h = 0, r = 0, a = 0} end,
	timer_off_value = -1
}

local function load(key)
	package.loaded.play = nil
	return dofile("play" .. key .. "main.luaskin")
end

function M.header(key)
	skin_config = nil
	return load(key)
end

function M.find(list, name)
	for _, v in ipairs(list) do
		if v.name == name then return v end
	end
end

function M.find_id(list, id)
	for _, v in ipairs(list) do
		if v.id == id then return v end
	end
end

-- selected : {[option name] = item name}, the first item is used for the others
-- file_path : {[file item name] = file name}, only the items already saved by the user
-- files : {[path with "*"] = path}, the files chosen by beatoraja
-- number : skin_config.number, nil = older than beatoraja 0.9.0
function M.skin(key, selected, number, file_path, files)
	local header = M.header(key)
	local option = {}
	for _, property in ipairs(header.property) do
		option[property.name] = property.item[1].op
		if selected[property.name] then
			option[property.name] = assert(M.find(property.item, selected[property.name]), selected[property.name]).op
		end
	end
	skin_config = {option = option, offset = {}, number = number, file_path = file_path or {}, get_path = function(path) return files and files[path] or path end}
	return load(key)
end

function M.check(label, actual, expected)
	M.count = M.count + 1
	if actual ~= expected then
		M.failed = M.failed + 1
		print("NG " .. label .. " : expected " .. tostring(expected) .. ", got " .. tostring(actual))
	end
end

function M.finish(name)
	print(name .. " : " .. M.count .. " checks, " .. M.failed .. " failed")
	if M.failed > 0 then os.exit(1) end
end

return M
