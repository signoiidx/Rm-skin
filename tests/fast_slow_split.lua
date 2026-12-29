-- Fast/Slow of keys and scratch shown separately (beatoraja 0.9.0+).
-- Run from the skin directory: lua tests/fast_slow_split.lua
local t = dofile("tests/helper.lua")
local SPLIT_ON = "Split (beatoraja 0.9.0+)"
local ids = {["fast"] = true, ["slow"] = true, ["fsms-num"] = true, ["fast-ms-num"] = true, ["slow-ms-num"] = true, ["fast-sc"] = true, ["slow-sc"] = true, ["fsms-num-sc"] = true}

-- Is anything for fast / slow drawn with the timer?
local function shown(skin, timer)
	local fast, slow = false, false
	for _, dst in ipairs(skin.destination) do
		if ids[dst.id] and dst.timer == timer and dst.draw() then
			if not dst.id:find("^slow") then fast = true end
			if not dst.id:find("^fast") then slow = true end
		end
	end
	return fast, slow
end

local function count(skin, timer)
	local n = 0
	for _, dst in ipairs(skin.destination) do
		if ids[dst.id] and dst.timer == timer then n = n + 1 end
	end
	return n
end

-- 9key has no scratch
t.check("9key option", t.find(t.header(9).property, t.SPLIT), nil)
-- An unsaved item must not be left to beatoraja, which picks a random file
for _, key in ipairs({5, 7}) do
	for file, path in pairs({[""] = "S-Fast_Slow.png", ["Fast_Slow.png"] = "*.png"}) do
		local saved = file ~= "" and {["Fast/Slow: Scratch Character"] = file} or {}
		local skin = t.skin(key, {["Fast/Slow Type"] = "Sign : Center", [t.SPLIT] = t.find(t.header(key).property, t.SPLIT).item[2].name}, {[t.THRESHOLD] = -3}, saved)
		local actual
		for _, source in ipairs(skin.source) do
			if source.id == "fs_char_sc_src" then actual = source.path end
		end
		t.check(key .. "key scratch image, saved = " .. file, actual, "parts/fast_slow/character_scratch/" .. path)
	end
end
t.check("9key image", t.find(t.header(9).filepath, "Fast/Slow: Scratch Character"), nil)
t.check("9key offset", t.find(t.header(9).offset, "F/S Scratch Position"), nil)

for _, key in ipairs({5, 7}) do
	t.check(key .. "key image", t.find(t.header(key).filepath, "Fast/Slow: Scratch Character").def, "S-Fast_Slow")
	t.check(key .. "key offset", t.find(t.header(key).offset, "F/S Scratch Position") ~= nil, true)
	for _, layout in ipairs(t.find(t.header(key).property, "Fast/Slow Type").item) do
		for _, threshold in ipairs({"Default", "Custom"}) do
			local label = key .. "key " .. layout.name .. " " .. threshold
			local selected = {["Fast/Slow Type"] = layout.name, ["Fast/Slow Threshold"] = threshold, [t.SPLIT] = SPLIT_ON}

			-- Older versions fall back to the display for both
			local old = t.skin(key, selected, nil)
			t.check(label .. " old version", count(old, 46) > 0 and count(old, 240) + count(old, 243) == 0, true)

			local skin = t.skin(key, selected, {[t.THRESHOLD] = -3})
			t.check(label .. " shared timer", count(skin, 46), 0)
			for _, dst in ipairs(skin.destination) do
				if dst.id == "fast" or dst.id == "slow" then
					t.check(label .. " key image", dst.timer, 240)
				elseif dst.id == "fast-sc" or dst.id == "slow-sc" then
					t.check(label .. " scratch image", dst.timer, 243)
				end
			end
			for _, value in ipairs(skin.value) do
				if value.id == "fsms-num-sc" then
					t.check(label .. " scratch ref", value.ref, 531)
				elseif ids[value.id] then
					t.check(label .. " key ref", value.ref, 528)
				end
			end

			-- Same height as the keys, one row above only if they could overlap
			for _, target2 in ipairs(t.find(t.header(key).property, "Target2 (Left)").item) do
				for _, side in ipairs({"Left", "Right"}) do
					selected["Target2 (Left)"], selected["Scratch Side"] = target2.name, side
					local x, y = {}, {}
					for _, dst in ipairs(t.skin(key, selected, {[t.THRESHOLD] = -3}).destination) do
						if ids[dst.id] then x[dst.timer], y[dst.timer] = dst.dst[1].x, dst.dst[1].y end
					end
					local raised = layout.name:find("Right", 1, true) ~= nil or target2.name ~= "Off"
					t.check(label .. " height, Target2 " .. target2.name .. ", scratch " .. side, y[243] - y[240], raised and 45 or 0)
					if layout.name:find("Right", 1, true) == nil then
						t.check(label .. " position, scratch " .. side, x[243] < x[240], side == "Left")
					end
				end
			end

			local is_ms = layout.name:find("MS", 1, true) ~= nil
			for _, k in ipairs({0, 40, -40, 5}) do			-- 0 and 5 : PGREAT
				for _, s in ipairs({0, 40, -40, 5}) do
					t.options = {[1244] = k == 40, [1245] = k == -40, [1246] = s == 40, [1247] = s == -40}
					t.numbers = {[528] = k, [531] = s, [525] = s}
					for name, case in pairs({key = {240, k}, scratch = {243, s}}) do
						local fast, slow = shown(skin, case[1])
						local text = label .. " key " .. k .. " scratch " .. s .. " : " .. name
						if is_ms then
							t.check(text, fast or slow, math.abs(case[2]) == 40)
						else
							t.check(text .. " fast", fast, case[2] == 40)
							t.check(text .. " slow", slow, case[2] == -40)
						end
					end
				end
			end
		end
	end
end
t.finish("fast_slow_split")
