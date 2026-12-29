-- Fallback font (beatoraja 0.8.9+)
local t = dofile("tests/helper.lua")

for _, key in ipairs({5, 7, 9}) do
	local fonts = t.skin(key, {}).font
	t.check(key .. "key fonts", #fonts, 3)
	for _, font in ipairs(fonts) do
		local label = key .. "key font " .. font.id
		local file = io.open(font.path, "rb")
		t.check(label .. " exists", file ~= nil, true)
		if file then file:close() end
		-- Relative to skin/Rm-skin
		t.check(label .. " fallback", font.fallback and font.fallback[1].path, "../../font/VL-Gothic-Regular.ttf")
	end
end
t.finish("font")
