-- Lane pattern of RANDOM (beatoraja 0.9.0+)
local t = dofile("tests/helper.lua")
local ON = "On (beatoraja 0.9.0+)"

-- Returns the shown pattern from left to right
local function shown(skin)
	local text, list = {}, {}
	for _, v in ipairs(skin.text) do text[v.id] = v.constantText end
	for _, dst in ipairs(skin.destination) do
		if tostring(dst.id):find("random-pattern-", 1, true) and dst.draw() then
			table.insert(list, {x = dst.dst[1].x, text = text[dst.id]})
		end
	end
	table.sort(list, function(a, b) return a.x < b.x end)
	local s = ""
	for i, v in ipairs(list) do
		if i > 1 then t.check("no overlap", v.x - list[i - 1].x >= 16, true) end
		s = s .. v.text
	end
	return s
end

-- keys : event_index(450-), scratch : event_index(459)
local function set(keys, scratch)
	t.events = {[459] = scratch}
	for i, v in ipairs(keys) do t.events[449 + i] = v end
end

local cases = {
	-- key, keys, scratch, shown with the scratch on the left, on the right
	{5, {3, 1, 5, 2, 4}, 0, "S31524", "31524S"},
	{5, {6, 1, 5, 2, 4}, 3, "3S1524", "S15243"},
	{7, {3, 1, 5, 2, 7, 4, 6}, 0, "S3152746", "3152746S"},
	{7, {8, 1, 5, 2, 7, 4, 6}, 3, "3S152746", "S1527463"},
	{9, {3, 1, 5, 2, 7, 4, 6, 9, 8}, 0, "315274698", "315274698"}
}
for _, c in ipairs(cases) do
	local key = c[1]
	for i, side in ipairs({"Left", "Right"}) do
		local label = key .. "key, scratch " .. side
		local skin = t.skin(key, {["Random Pattern"] = ON, ["Scratch Side"] = side}, {[t.THRESHOLD] = -3})
		set(c[2], c[3])
		t.check(label, shown(skin), c[3 + i])
		set({}, 0)
		t.check(label .. ", no pattern", shown(skin), "")
		t.events = {[450] = -2147483648, [459] = -2147483648}
		t.check(label .. ", invalid", shown(skin), "")

		set(c[2], c[3])
		t.check(label .. ", off", shown(t.skin(key, {["Scratch Side"] = side}, {[t.THRESHOLD] = -3})), "")
	end
end
-- Colors follow the note images
local function color(skin, source)
	for _, dst in ipairs(skin.destination) do
		if dst.id == "random-pattern-1-" .. source then
			return string.format("%02x%02x%02x", dst.dst[1].r, dst.dst[1].g, dst.dst[1].b)
		end
	end
end
local function path(skin, id)
	for _, source in ipairs(skin.source) do
		if source.id == id then return source.path end
	end
end
for _, c in ipairs({
	-- key, folder, align, sources of white / blue / yellow / scratch
	{5, "7key", "Center", {1, 2, 3, 6}}, {5, "5keyL", "Enlarge", {1, 2, 3, 6}}, {7, "7key", nil, {1, 2, 4, 8}}, {9, "9key", nil, {2, 3, 5, 1}}
}) do
	local dir, label = "parts/notes/" .. c[2] .. "/", c[1] .. "key " .. c[2]
	local selected = {["Random Pattern"] = ON, ["Notes 5Key Align"] = c[3]}
	local skin = t.skin(c[1], selected, {[t.THRESHOLD] = -3}, nil, {
		[dir .. "1-1_white/*.png"] = "skin/Rm-skin/" .. dir .. "1-1_white/Red_#Bordered_#fc0014.png",
		[dir .. "2-1_blue/*.png"] = "skin\\Rm-skin\\parts\\notes\\" .. c[2] .. "\\2-1_blue\\Purple_#Partition_#a254e5.png",
		[dir .. "3-1_yellow/*.png"] = "skin/Rm-skin/" .. dir .. "3-1_yellow/my note.png"
	})
	for i, expected in ipairs({"fc0014", "a254e5", "ffde35", "5def35"}) do
		t.check(label .. " color " .. i, color(skin, c[4][i]), expected)
	end
	t.check(label .. " file", path(skin, "notes_wh_src"), dir .. "1-1_white/Red_#Bordered_#fc0014.png")
	t.check(label .. " file, backslash", path(skin, "notes_bl_src"), dir .. "2-1_blue/Purple_#Partition_#a254e5.png")
	t.check(label .. " file, unknown", path(skin, "notes_sc_src"), dir .. "4-1_scratch/*.png")
	t.check(label .. " file, off", path(t.skin(c[1], {["Notes 5Key Align"] = c[3]}, {}), "notes_wh_src"), dir .. "1-1_white/*.png")
end
t.finish("random_pattern")
