-- Fast/Slow display when keys and scratch are shown together.
-- Run from the skin directory: lua tests/fast_slow.lua
--
-- Based on tests/fast_slow.lua of Rmz-skin by hyrorre (GPLv3)
-- https://github.com/hyrorre/Rmz-skin (commit 4f3fe2b)
-- Changes: removed the cases for bmz-player's own ref, added 5key / 9key and the Custom threshold.
local t = dofile("tests/helper.lua")

local cases = {
	-- PGREAT, signed ms, option, expected (Default), expected (Custom : 22 ms on 5key / 7key, 17 ms on 9key)
	{true,    0, 0,    "",     ""},
	{true,   16, 0,    "",     ""},
	{false,   1, 1242, "fast", ""},
	{false,  -1, 1243, "slow", ""},
	{false,  40, 1242, "fast", "fast"},
	{false, -40, 1243, "slow", "slow"},
}

for _, key in ipairs({5, 7, 9}) do
	for _, layout in ipairs(t.find(t.header(key).property, "Fast/Slow Type").item) do
		for i, threshold in ipairs({"Default", "Custom"}) do
			local skin = t.skin(key, {["Fast/Slow Type"] = layout.name, ["Fast/Slow Threshold"] = threshold}, {[t.THRESHOLD] = -3})
			local draw = {}
			for _, dst in ipairs(skin.destination) do draw[dst.id] = dst.draw end
			for n, case in ipairs(cases) do
				t.options = {[241] = case[1], [case[3]] = true}
				t.numbers = {[525] = case[2]}
				local expected = case[3 + i]
				local label = key .. "key " .. layout.name .. " " .. threshold .. " #" .. n
				if layout.name:find("Sign", 1, true) then
					t.check(label .. " fast", draw["fast"](), expected == "fast")
					t.check(label .. " slow", draw["slow"](), expected == "slow")
				elseif layout.name:find("Center", 1, true) then
					t.check(label, draw["fsms-num"]() or false, expected ~= "")
				elseif threshold == "Default" then
					-- Both are drawn, the images hide the wrong side
					t.check(label .. " fast", draw["fast-ms-num"](), expected ~= "")
					t.check(label .. " slow", draw["slow-ms-num"](), expected ~= "")
				else
					t.check(label .. " fast", draw["fast-ms-num"](), expected == "fast")
					t.check(label .. " slow", draw["slow-ms-num"](), expected == "slow")
				end
			end
		end
	end
end
t.finish("fast_slow")
