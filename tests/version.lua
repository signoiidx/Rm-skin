-- The version in the skin name is the same as the latest one in readme.txt.
-- Run from the skin directory: lua tests/version.lua
local t = dofile("tests/helper.lua")

local latest
for line in io.lines("readme.txt") do
	latest = line:match("^%-%-%-%- ver ([%w%.]+)") or latest
end
for _, key in ipairs({5, 7, 9}) do
	t.check(key .. "key name", t.header(key).name:match("ver ([%w%.]+)"), latest)
end
t.finish("version")
