-- Fast/Slow threshold in ms, and the numeric option of beatoraja 0.9.0+.
-- Run from the skin directory: lua tests/threshold.lua
local t = dofile("tests/helper.lua")

for _, key in ipairs({5, 7, 9}) do
	local header = t.header(key)
	local number = t.find(header.number, t.THRESHOLD)
	t.check(key .. "key default", number.def, -3)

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
t.finish("threshold")
