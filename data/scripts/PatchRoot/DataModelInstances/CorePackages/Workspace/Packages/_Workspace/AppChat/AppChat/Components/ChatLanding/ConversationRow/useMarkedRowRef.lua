-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local React = require(AppChatParent.React)
local Signals = require(AppChatParent.Signals)
local SignalsReact = require(AppChatParent.SignalsReact)
local ViewRecycler = require(AppChatParent.ViewRecycler)

local ConversationRowLookup = require(script.Parent.Parent.ConversationRowLookup)

local function useMarkedRowRef(arg1, tbl1)
    local var1 = ViewRecycler.useRecyclingAssignment()
    local var2 = React.useMemo(function()
        local getRow, setRow = Signals.createSignal(nil)
        return {
            getRow = getRow,
            setRow = setRow,
            getIsMarking = Signals.createComputed(function(arg2): boolean
                return arg1(arg2).presentationSignal(arg2).markRows == true
            end)
        }
    end, { arg1 })
    local var3 = SignalsReact.useSignalState(var2.getIsMarking)

    local var4 = React.useCallback(function(current)
        if tbl1 ~= nil then
            tbl1.current = current
        end
        var2.setRow(current)
    end, { tbl1, var2 })

    React.useEffect(function()
        if not var3 then
            return nil
        end
        local var5 = nil
        local effect = Signals.createEffect(function(arg2)
            local id = arg1(arg2).id
            local row = var2.getRow(arg2)
            local bool1 = var1(arg2) ~= nil
            if var5 ~= nil and var5 ~= row then
                ConversationRowLookup.mark(var5, nil)
            end
            var5 = row
            if row == nil then
                return
            end

            local mark = ConversationRowLookup.mark

            if not bool1 then
                id = nil
            end

            mark(row, id)
        end)

        return function()
            effect()
            if var5 ~= nil then
                ConversationRowLookup.mark(var5, nil)
            end
        end
    end, {
        arg1,
        var2,
        var1,
        var3
    })
    return if var3 then var4 else nil
end

return useMarkedRowRef
