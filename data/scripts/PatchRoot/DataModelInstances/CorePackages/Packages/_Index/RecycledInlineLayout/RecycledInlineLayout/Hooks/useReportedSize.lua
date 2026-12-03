-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)
local Signals = require(RecycledInlineLayoutParent.Signals)

local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

local bool1 = false

local function useReportedSize(arg1)
    local var1 = React.useContext(ReportSizeContext) or nil

    React.useLayoutEffect(function()
        if var1 == nil then
            if not bool1 then
                bool1 = true
                warn("useReportedSize does nothing outside an Atomic Leaf's view (a Leaf without split)")
            end
            return
        end
        local var2 = Reactive.peek(arg1)
        if var2 ~= nil then
            var1(var2)
        end
    end)

    React.useLayoutEffect(function()
        if var1 == nil then
            return nil
        end
        local function reportValue(vector2: Vector2?) -- Luacid: Inlined by compiler; 1 call site recovered
            if vector2 ~= nil then
                var1(vector2)
            end
        end
        local var2 = arg1
        if Reactive.isBinding(var2) then
            return React.__subscribeToBinding(var2, reportValue)
        elseif Reactive.isSignal(var2) then
            return Signals.createEffect(function(arg2)
                reportValue((var2(arg2)))
            end)
        end
        return nil
    end, { var1, arg1 })
end

return useReportedSize
