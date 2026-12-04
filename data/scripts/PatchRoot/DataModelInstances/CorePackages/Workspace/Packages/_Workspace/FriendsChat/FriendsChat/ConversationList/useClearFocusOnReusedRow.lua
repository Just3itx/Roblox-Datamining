-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:21:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsChatParent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(FriendsChatParent.React)
local FocusNavigationContext = require(FriendsChatParent.ReactFocusNavigation).FocusNavigationContext

local function noop() end

local function useClearFocusOnReusedRow(tbl1, tbl2)
    local var1 = React.useContext(FocusNavigationContext)

    React.useEffect(function()
        if var1 == nil then
            return nil
        end
        local var2 = var1
        local func1 = noop

        local function onFocusChanged(arg1)
            if arg1 == nil then
                return
            end
            func1()
            func1 = noop
            local current = tbl1.current
            local conversationId = if current == nil then nil else current.getConversationId(arg1)

            if current == nil or conversationId == nil then
                return
            end
            tbl2.current = nil
            func1 = current.onRowReused(arg1, function()
                func1()
                func1 = noop
                local value = var2.focusedGuiObject:getValue()
                if value ~= arg1 and value ~= nil then
                    return
                end
                tbl2.current = conversationId
                if value == arg1 then
                    var2:focusGuiObject(nil, false)
                end
            end)
        end

        local var3 = var2.focusedGuiObject:subscribe(onFocusChanged)
        onFocusChanged(var2.focusedGuiObject:getValue())
        return function()
            var3:unsubscribe()
            func1()
        end
    end, { var1, tbl1, tbl2 })
end

return useClearFocusOnReusedRow
