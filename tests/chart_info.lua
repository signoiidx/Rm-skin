-- Judge rule and warning of missing files (beatoraja 0.9.0+)
local t = dofile("tests/helper.lua")
local ON = "On (beatoraja 0.9.0+)"
local RULE, MISSING = "Judge Rule", "Missing Files Warning"
local NEW = {[t.THRESHOLD] = -3}
local state = package.loaded.main_state
local rule = ""
state.text = function(id) return id == 1011 and rule or "" end

-- The shown text, nil = hidden
local function shown(skin, id)
	for _, dst in ipairs(skin.destination) do
		if dst.id == id and dst.draw() then
			for _, text in ipairs(skin.text) do
				if text.id == id then return text.value() end
			end
		end
	end
end

local function setFiles(sound, bga, count)
	t.options[1187], t.options[1188] = sound ~= nil, bga ~= nil
	t.options[1186] = sound ~= nil or bga ~= nil
	sound, bga = sound or 1000, bga or 1000
	t.numbers[355], t.numbers[356] = math.floor(sound / 10), sound % 10
	t.numbers[357], t.numbers[358] = math.floor(bga / 10), bga % 10
	t.numbers[359] = count
end

for _, key in ipairs({5, 7, 9}) do
	local label = key .. "key, "
	local skin = t.skin(key, {[RULE] = ON, [MISSING] = ON}, NEW)
	rule = ""
	t.check(label .. "no rule", shown(skin, "judge-rule"), nil)
	for _, name in ipairs({"beatoraja", "Lunatic Rave 2", "Angolmois (1 ms)"}) do
		rule = name
		t.check(label .. name, shown(skin, "judge-rule"), name)
	end

	setFiles()
	t.check(label .. "complete", shown(skin, "missing-files"), nil)
	setFiles(935, 500, 12)
	t.check(label .. "both", shown(skin, "missing-files"), "12 FILES MISSING (AVAILABLE: SOUND 93.5%, BGA 50.0%)")
	setFiles(999, nil, 1)
	t.check(label .. "sound", shown(skin, "missing-files"), "1 FILE MISSING (AVAILABLE: SOUND 99.9%)")
	setFiles(nil, 0, 3)
	t.check(label .. "bga", shown(skin, "missing-files"), "3 FILES MISSING (AVAILABLE: BGA 0.0%)")
	for _, id in ipairs({355, 356, 357, 358, 359}) do t.numbers[id] = -2147483648 end
	t.check(label .. "no details", shown(skin, "missing-files"), "FILES MISSING")

	setFiles(935, 500, 12)
	for _, c in ipairs({
		{"off", {}, NEW}, {"rule only", {[RULE] = ON}, NEW, "Angolmois (1 ms)"},
		{"warning only", {[MISSING] = ON}, NEW, nil, "12 FILES MISSING (AVAILABLE: SOUND 93.5%, BGA 50.0%)"},
		{"old version", {[RULE] = ON, [MISSING] = ON}, nil}
	}) do
		skin = t.skin(key, c[2], c[3])
		t.check(label .. c[1] .. " (rule)", shown(skin, "judge-rule"), c[4])
		t.check(label .. c[1] .. " (warning)", shown(skin, "missing-files"), c[5])
	end
end
t.finish("chart_info")
