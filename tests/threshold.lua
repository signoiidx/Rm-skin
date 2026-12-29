-- Fast/Slow threshold in ms, and the numeric option of beatoraja 0.9.0+.
-- Run from the skin directory: lua tests/threshold.lua
local t = dofile("tests/helper.lua")

for _, key in ipairs({5, 7, 9}) do
	local header = t.header(key)
	local number = t.find(header.number, t.THRESHOLD)
	t.check(key .. "key default", number.def, 0)

	-- The number is shown right below "Fast/Slow Threshold"
	local items = header.category.property.item
	local position
	for i, category in ipairs(items) do
		if category == number.category then position = i end
	end
	t.check(key .. "key category", items[position - 1], t.find(header.property, "Fast/Slow Threshold").category)

	-- judge rank option -> default threshold (0 = none of them)
	local bases = key == 9 and {[0] = 20} or {[183] = 20, [182] = 15, [181] = 10, [180] = 5, [0] = 25}
	for rank, base in pairs(bases) do
		for _, case in ipairs({
			-- threshold, value of the numeric option (nil = older version), expected
			{"Default", nil, base},
			{"Default", 10,  base},
			{"Custom",  nil, base - 3},	-- customize/CUSTOMIZE.lua
			{"Custom",  -3,  base - 3},
			{"Custom",  0,   base},
			{"Custom",  7,   base + 7},
			{"Custom",  25,  base + 25},
			{"Custom",  -25, math.max(base - 25, 0)},
		}) do
			t.options = {[rank] = true}
			local skin = t.skin(key, {["Fast/Slow Threshold"] = case[1]}, case[2] and {[t.THRESHOLD] = case[2]})
			local actual
			for _, value in ipairs(skin.value) do
				if value.id == "threshold-num" then actual = value.value() end
			end
			t.check(key .. "key rank " .. rank .. " " .. case[1] .. " " .. tostring(case[2]), actual, case[3])
		end
	end
end

-- The default follows the judge rule in use (beatoraja 0.9.0+)
local LR2 = {[180] = 8, [181] = 15, [182] = 18, [183] = 21, [184] = 18, [0] = 18}
local ANGOLMOIS = {[180] = 14, [181] = 14, [182] = 14, [183] = 14, [184] = 14, [0] = 14}
local STANDARD = {[180] = 5, [181] = 10, [182] = 15, [183] = 20, [184] = 25, [0] = 25}
local state = package.loaded.main_state
local text = state.text
for _, key in ipairs({5, 7, 9}) do
	for rule, windows in pairs({
		["Lunatic Rave 2"] = LR2, ["Pulsus"] = LR2, ["Angolmois (1 ms)"] = ANGOLMOIS,
		["beatoraja"] = STANDARD, ["Unknown rule"] = STANDARD, [""] = STANDARD
	}) do
		state.text = function(id) return id == 1011 and rule or "" end
		for rank, window in pairs(windows) do
			local base = (key == 9 and windows == STANDARD) and 20 or window
			t.options = {[rank] = true}
			for _, case in ipairs({{"Default", 7, base}, {"Custom", 0, base}, {"Custom", 7, base + 7}, {"Custom", -25, 0}}) do
				local skin = t.skin(key, {["Fast/Slow Threshold"] = case[1]}, {[t.THRESHOLD] = case[2]})
				t.check(key .. "key " .. rule .. " rank " .. rank .. " " .. case[1] .. " " .. case[2], t.find_id(skin.value, "threshold-num").value(), case[3])
			end
		end
	end
	-- Older versions have no judge rules: the text is not read
	state.text = function(id) assert(id ~= 1011, "text 1011 on an older version") return "" end
	t.options = {[182] = true}
	t.check(key .. "key older", t.find_id(t.skin(key, {}, nil).value, "threshold-num").value(), key == 9 and 20 or 15)
end
state.text = text
t.finish("threshold")
