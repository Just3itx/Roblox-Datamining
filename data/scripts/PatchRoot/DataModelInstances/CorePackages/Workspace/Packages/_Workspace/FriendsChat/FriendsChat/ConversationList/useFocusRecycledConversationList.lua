-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:21:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsChat = script:FindFirstAncestor("FriendsChat")
local FriendsChatParent = FriendsChat.Parent
local RunService = game:GetService("RunService")

local React = require(FriendsChatParent.React)
local ReactFocusNavigation = require(FriendsChatParent.ReactFocusNavigation)
local Signals = require(FriendsChatParent.Signals)

local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isFocusRequestFresh = require(FriendsChat.Focus.isFocusRequestFresh)
local useClearFocusOnReusedRow = require(script.Parent.useClearFocusOnReusedRow)

local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext

local function useFocusRecycledConversationList(current: string?, callback: (...any) -> (...any))
    local var1 = React.useContext(FocusNavigationContext)
    local var2 = React.useRef(nil)
    local var3 = React.useRef(current)
    var3.current = current
    local var4 = React.useRef(nil)
    useClearFocusOnReusedRow(var2, var4)

    local var5 = React.useRef(nil)

    local var6 = React.useCallback(function()
        local current2 = var2.current
        local current3 = var3.current
        if current2 == nil or current3 == nil then
            return nil
        end
        return current2.findRow(current3)
    end, {})

    React.useEffect(function()
        local friendsChatNavigationStore = GetFriendsChatNavigationStore(false)
        local function getFocused() -- Luacid: Inlined by compiler; 1 call site recovered
            if var1 ~= nil then
                return (var1.focusedGuiObject:getValue())
            end

            return nil
        end
        local connection = nil
        local function stopWaiting() -- Luacid: Inlined by compiler; 3 call sites recovered
            if connection ~= nil then
                connection:Disconnect()
                connection = nil
            end
        end
        local effect = Signals.createEffect(function(arg1)
            stopWaiting()
            local requestTime = friendsChatNavigationStore.getConversationListFocusRequestTime(arg1)
            if requestTime == nil then
                return
            end
            local current2 = var5.current
            local var7

            if current2 ~= nil and current2.requestTime == requestTime then
                var7 = current2.focused
            else
                if var1 ~= nil then
                    var7 = var1.focusedGuiObject:getValue()
                else
                    var7 = nil
                end

                var5.current = { requestTime = requestTime, focused = var7 }
            end

            local function tryConsume(): boolean
                local focused = getFocused()
                local var8 = isFocusRequestFresh(requestTime, os.clock(), 5) and (focused == nil or focused == var7)
                local var9 = if var8 then var6() else nil

                if var8 and var9 == nil then
                    return false
                end
                if var9 ~= nil then
                    callback(var9)
                end
                friendsChatNavigationStore.clearConversationListFocusRequest()
                return true
            end
            if tryConsume() then
                return
            end

            connection = RunService.Heartbeat:Connect(function()
                if tryConsume() then
                    stopWaiting()
                end
            end)
        end)

        return function()
            effect()
            stopWaiting()
        end
    end, { var1, var6, callback })

    return var2, (React.useCallback(function()
        local current2 = var2.current
        if current2 == nil then
            return {}
        end
        local current3 = var4.current

        local var7 = (if current3 == nil then nil else current2.findRow(current3)) or var6()
        return if var7 == nil then {} else { var7 }
    end, { var6 }))
end

return useFocusRecycledConversationList
