-- Best record (beatoraja 0.9.0+)
local t = dofile("tests/helper.lua")
local ON = "On (beatoraja 0.9.0+)"
local state = package.loaded.main_state
local record = {}
local names = {"clear_best", "minbp_best", "maxcombo_best", "playcount", "clearcount"}

local function setApi(is_available)
	for _, name in ipairs(names) do
		state[name] = is_available and function() return record[name] end or nil
	end
end

-- "label=value" of the shown items from left to right
local function shown(skin)
	local text, list = {}, {}
	for _, v in ipairs(skin.text) do text[v.id] = v end
	for _, dst in ipairs(skin.destination) do
		local id = tostring(dst.id)
		if id:find("^best%-") and text[id] and not id:find("%-label$") and dst.draw() then
			table.insert(list, {x = dst.dst[1].x, s = text[id .. "-label"].constantText .. "=" .. text[id].value()})
		end
	end
	table.sort(list, function(a, b) return a.x < b.x end)
	local s = {}
	for i, v in ipairs(list) do s[i] = v.s end
	return table.concat(s, " ")
end

local function set(clear, bp, combo, play, clears)
	record = {clear_best = clear, minbp_best = bp, maxcombo_best = combo, playcount = play, clearcount = clears}
end

for _, key in ipairs({5, 7, 9}) do
	setApi(true)
	local skin = t.skin(key, {["Best Record"] = ON}, {[t.THRESHOLD] = -3})
	set(6, 12, 1234, 56, 34)
	t.check(key .. "key", shown(skin), "BEST LAMP=HARD MIN BP=12 MAX COMBO=1234 PLAY=56 CLEAR=34")
	set(8, 0, 124, 1, 1)
	t.check(key .. "key, BP 0", shown(skin), "BEST LAMP=FULLCOMBO MIN BP=0 MAX COMBO=124 PLAY=1 CLEAR=1")
	set(0, nil, nil, 0, 0)
	t.check(key .. "key, no record", shown(skin), "BEST LAMP=NO PLAY PLAY=0 CLEAR=0")
	set()
	t.check(key .. "key, not loaded", shown(skin), "")
	for i, name in ipairs({"FAILED", "A-EASY", "L-A-EASY", "EASY", "NORMAL", "HARD", "EX-HARD", "FULLCOMBO", "PERFECT", "MAX"}) do
		set(i)
		t.check(key .. "key, lamp " .. i, shown(skin), "BEST LAMP=" .. name)
	end

	set(6, 12, 1234, 56, 34)
	t.check(key .. "key, off", shown(t.skin(key, {}, {[t.THRESHOLD] = -3})), "")
	setApi(false)
	t.check(key .. "key, old version", shown(t.skin(key, {["Best Record"] = ON})), "")
end
t.finish("best_record")
