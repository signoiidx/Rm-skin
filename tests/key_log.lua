-- Presses and Fast/Slow of each lane (beatoraja 0.9.0+)
local t = dofile("tests/helper.lua")
local state = package.loaded.main_state
local TOP, BGA = "Lane Top (beatoraja 0.9.0+)", "BGA (beatoraja 0.9.0+)"
local log = {}

local function setApi(is_available)
	state.key_log_count = is_available and function(side, offset, kind)
		t.check("side", side, 0)
		return function() return log[offset] and log[offset][kind] or 0 end
	end or nil
end

local function byId(list)
	local m = {}
	for _, v in ipairs(list) do m[v.id] = v end
	return m
end

for _, c in ipairs({{5, 6}, {7, 8}, {9, 9}}) do
	local key, lanes = c[1], c[2]
	local scratch = key ~= 9 and lanes or nil
	for _, side in ipairs({"Left", "Right"}) do
		for _, layout in ipairs({TOP, BGA}) do
			local label = key .. "key, " .. layout .. ", scratch " .. side
			setApi(true)
			local skin = t.skin(key, {["Key Log"] = layout, ["Scratch Side"] = side}, {[t.THRESHOLD] = -3})
			local text, graph, dst = byId(skin.text), byId(skin.graph), byId(skin.destination)

			log = {}
			for lane = 1, lanes do
				local id = "key-log-" .. lane
				t.check(label .. " fast, no press", graph[id .. "-fast"].value(), 0)
				if layout == TOP then t.check(label .. " press, no press", text[id .. "-press"].value(), "0") end
			end

			-- Every lane has its own values
			for offset = 0, 9 do log[offset] = {press = 100 + offset, fast = offset + 1, slow = 20 - offset} end
			for lane = 1, lanes do
				local id, offset = "key-log-" .. lane, lane == scratch and 0 or lane
				local press, fast, slow = 100 + offset, offset + 1, 20 - offset
				if layout == TOP then
					t.check(label .. " press " .. lane, text[id .. "-press"].value(), tostring(press))
					t.check(label .. " fast " .. lane, graph[id .. "-fast"].value(), fast / (fast + slow))
					-- On the notes of the lane
					local note = skin.note.dst[lane]
					t.check(label .. " x " .. lane, dst[id .. "-fast"].dst[1].x, note.x + 4)
				else
					t.check(label .. " fast " .. lane, graph[id .. "-fast"].value(), fast / press * 2)
					t.check(label .. " slow " .. lane, graph[id .. "-slow"].value(), slow / press * 2)
					t.check(label .. " name " .. lane, text[id .. "-name"].constantText, lane == scratch and "S" or tostring(lane))
					local column = lane
					if scratch and side == "Left" then column = lane == scratch and 1 or lane + 1 end
					local first = dst["key-log-" .. ((scratch and side == "Left") and scratch or 1) .. "-fast"].dst[1].x
					t.check(label .. " x " .. lane, dst[id .. "-fast"].dst[1].x, first + math.floor(420 / lanes) * (column - 1))
				end
			end
			if layout == BGA then
				log[1] = {press = 10, fast = 9, slow = 1}
				t.check(label .. " max", graph["key-log-1-fast"].value(), 1)
			end

			setApi(false)
			t.check(label .. ", old version", byId(t.skin(key, {["Key Log"] = layout}).destination)["key-log-white"], nil)
		end
	end
	setApi(true)
	t.check(key .. "key, off", byId(t.skin(key, {}, {[t.THRESHOLD] = -3}).destination)["key-log-white"], nil)
end
t.finish("key_log")
