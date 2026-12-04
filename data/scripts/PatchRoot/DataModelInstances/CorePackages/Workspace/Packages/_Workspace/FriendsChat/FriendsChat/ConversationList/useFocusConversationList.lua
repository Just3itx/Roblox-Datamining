-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:21:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsChat = script:FindFirstAncestor("FriendsChat")
local FriendsChatParent = FriendsChat.Parent

local React = require(FriendsChatParent.React)
local useStableSignal = require(FriendsChatParent.ChatUIPrimitives).Hooks.useStableSignal
local ReactFocusNavigation = require(FriendsChatParent.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local useContainerFocusBehavior = ReactFocusNavigation.useContainerFocusBehavior

local FFlagFriendsChatConversationListFocusNav = require(FriendsChatParent.SharedFlags).FFlagFriendsChatConversationListFocusNav

local FFlagFriendsChatUseViewRecyclerConversationList = require(FriendsChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local useConsumeFocusConversationListRequest = require(script.Parent.useConsumeFocusConversationListRequest)
local useFocusRecycledConversationList = require(script.Parent.useFocusRecycledConversationList)

local function useFocusConversationList(func1: (...any) -> (...any), str1: string?)
    local var1 = nil
    local var2, var3

    if FFlagFriendsChatConversationListFocusNav then
        local var4 = useFocusGuiObject()
        local var5
        var5, var2 = useStableSignal(nil)

        local var6 = React.useCallback(function(arg1)
            func1(false).resetAllTransparency()
            var4(arg1)
        end, { func1, var4 })

        useConsumeFocusConversationListRequest(var5, var6)

        local var7 = nil
        if FFlagFriendsChatUseViewRecyclerConversationList then
            local var8
            var1, var8 = useFocusRecycledConversationList(str1, var6)
            var7 = var8
        end

        local var8 = React.useMemo(function()
            return {
                getTargets = function()
                    if var7 ~= nil then
                        return var7()
                    end
                    local var8 = var5(false)
                    return if var8 == nil then {} else { var8 }
                end
            }
        end, { var5, var7 })

        var3 = useContainerFocusBehavior(var8, nil)
    else
        var3 = nil
        var2 = nil
    end
    return var3, var2, var1
end

return useFocusConversationList
