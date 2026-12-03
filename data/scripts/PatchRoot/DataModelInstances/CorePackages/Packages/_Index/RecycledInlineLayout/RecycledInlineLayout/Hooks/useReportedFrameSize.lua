-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)
local Signals = require(RecycledInlineLayoutParent.Signals)

local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local useReportedSize = require(RecycledInlineLayout.Hooks.useReportedSize)

local function offsetSize(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = uiScale(arg1)
    if var1 == 0 then
        return nil
    end
    local var2 = arg1.AbsoluteSize / var1
    return Vector2.new(math.round(var2.X * 100) / 100, math.round(var2.Y * 100) / 100)
end

local function useReportedFrameSize()
    local var1 = React.useState(function()
        local size, setSize = Signals.createSignal(nil)
        return { size = size, setSize = setSize }
    end)
    useReportedSize(var1.size)
    return React.useCallback(function(arg1)
        local var2 = offsetSize(arg1)

        if var2 ~= nil then
            var1.setSize(var2)
        end
    end, { var1 })
end

return useReportedFrameSize
