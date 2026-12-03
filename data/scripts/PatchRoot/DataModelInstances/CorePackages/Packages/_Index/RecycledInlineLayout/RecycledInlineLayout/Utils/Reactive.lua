-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayoutParent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local React = require(RecycledInlineLayoutParent.React)
local ReactIs = require(RecycledInlineLayoutParent.ReactIs)
local Signals = require(RecycledInlineLayoutParent.Signals)

local function isBinding(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    return ReactIs.isBinding(arg1)
end

local function isSignal(arg1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return type(arg1) == "function"
end

return {
    isBinding = isBinding,
    isSignal = isSignal,
    peek = function(arg1)
        if isBinding(arg1) then
            return arg1:getValue()
        elseif isSignal(arg1) then
            return arg1(false)
        end
        return arg1
    end,
    kindOf = function(arg1)
        if isBinding(arg1) then
            return "binding"
        end

        if isSignal(arg1) then
            return "signal"
        end

        return nil
    end,
    combine = function(str1: string, tbl1, func1: (...any) -> (...any))
        if str1 == "binding" then
            return React.joinBindings(tbl1):map(func1)
        end
        return Signals.createComputed(function(arg1)
            local tbl2 = ({})
            for value, value2 in tbl1 do
                tbl2[value] = value2(arg1)
            end
            return func1(tbl2)
        end)
    end
}
