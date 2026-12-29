-- Practice setting screen (beatoraja 0.8.9+)
local t = dofile("tests/helper.lua")
local state = package.loaded.main_state
local texts = {}
state.text = function(id) return texts[id] or "" end

local function isPractice(id) return tostring(id):find("^practice%-") ~= nil end

for _, key in ipairs({5, 7, 9}) do
	for _, version in ipairs({{"0.9.0", {[t.THRESHOLD] = 0}}, {"0.8.9", nil}}) do
		local label = key .. "key " .. version[1] .. ", "
		local skin = t.skin(key, {}, version[2])
		t.check(label .. "used by default", skin.practice and skin.practice.visibleItems, 10)

		local text, destination, act = {}, {}, {}
		for _, v in ipairs(skin.text) do text[v.id] = v end
		for _, v in ipairs(skin.image) do act[v.id] = v.act end
		for _, v in ipairs(skin.destination) do
			if isPractice(v.id) then table.insert(destination, v) end
		end
		local function shown()
			local ids, list = {}, {}
			for _, v in ipairs(destination) do
				if v.draw() then
					ids[v.id] = true
					if text[v.id] then list[text[v.id].constantText or text[v.id].value()] = true end
				end
			end
			return ids, list
		end

		-- Only while setting
		t.options, t.numbers, texts = {[81] = true}, {}, {}
		t.check(label .. "hidden during play", next((shown())), nil)

		-- 10 items, the 9th (GRAPHTYPE) is selected
		t.options = {[1080] = true, [3028] = true}
		for i = 0, 9 do
			t.options[3000 + i] = true
			texts[1060 + i], texts[1080 + i] = "LABEL" .. i, "  VALUE" .. i
		end
		for i = 410, 422 do t.numbers[i] = i end
		for _, graph in ipairs({"NOTETYPE", "JUDGE", "EARLYLATE"}) do
			texts[1088] = graph
			local ids, list = shown()
			for _, name in ipairs({"NOTETYPE", "JUDGE", "EARLYLATE"}) do
				t.check(label .. graph .. ", graph " .. name, ids["practice-graph-" .. name] or false, name == graph)
			end
			t.check(label .. graph .. ", value", list[graph], true)
			for i = 0, 9 do
				t.check(label .. "label " .. i, list["LABEL" .. i], true)
				if i ~= 8 then t.check(label .. "value " .. i, list["VALUE" .. i], true) end
				t.check(label .. "click " .. i, ids["practice-click-" .. i] and act["practice-click-" .. i], 370 + i)
			end
			for _, i in ipairs({410, 411, 412, 413, 414, 415, 416, 417, 418, 419, 421, 422}) do
				t.check(label .. "judge " .. i, list[tostring(i)], true)
			end
			t.check(label .. "loading", list["NOW LOADING..."], true)
			t.check(label .. "not ready", list["1KEY : START"], nil)
		end
		t.options[81] = true
		local _, list = shown()
		t.check(label .. "loaded", list["NOW LOADING..."], nil)
		t.check(label .. "ready", list["1KEY : START"], true)

		-- Everything stays in the information area
		local left = math.huge
		local right = 0
		for _, v in ipairs(destination) do
			if v.id == "practice-white" then
				left, right = math.min(left, v.dst[1].x), math.max(right, v.dst[1].x + v.dst[1].w)
			end
		end
		t.check(label .. "width", right - left, 600)

		skin = t.skin(key, {["Practice Screen"] = "Default"}, version[2])
		t.check(label .. "default screen", skin.practice, nil)
		local found = false
		for _, v in ipairs(skin.destination) do found = found or isPractice(v.id) end
		t.check(label .. "default screen, nothing added", found, false)
	end
end
t.finish("practice")
