-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
local _Types = require(RecycledInlineLayout.Types)
local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)

local function measureNaturalWidth(tbl1, arg1): number
    local var1 = flatten(tbl1, Reactive.peek)
    return math.ceil(layout(var1, math.huge, {}, arg1 or { measureText = measureText, tokens = nil }).naturalWidth)
end

return measureNaturalWidth
