-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local NotificationService = game:GetService("NotificationService")

local RealtimeDelivery = require(MomentsParent.RealtimeDelivery)
local getIsActivityPending, var2 = require(MomentsParent.Signals).createSignal(false)

local var3 = nil
local tbl1 = {
    onActivityPing = function() end,
    onReconnected = function() end
}
local var4 = nil

local function onActivityEvent(arg1)
    if type(arg1) == "table" and arg1.type == "ActivityPending" and arg1.surface == "moments" then
        var2(true)
        tbl1.onActivityPing()
    end
end

local function onConnectionChanged(connectionState)
    local var5 = var4
    var4 = connectionState

    if connectionState == Enum.ConnectionState.Connected and var5 ~= nil and var5 ~= Enum.ConnectionState.Connected then
        tbl1.onReconnected()
    end
end

return {
    subscribe = function(tbl2, tbl3)
        if var3 ~= nil then
            return
        end

        tbl2 = tbl2 or {
            onActivityPing = function() end,
            onReconnected = function() end
        }
        tbl1 = tbl2

        var4 = nil
        local var5 = tbl3 or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
        var3 = { var5:observeEvent("EngagementActivityV1", onActivityEvent), var5:observeEvent("signalR", onConnectionChanged) }
    end,
    unsubscribe = function()
        if var3 == nil then
            return
        end

        for _, value in var3 do
            value:disconnect()
        end
        var3 = nil
    end,
    getIsActivityPending = getIsActivityPending,
    clearPendingActivity = function()
        var2(false)
    end
}
