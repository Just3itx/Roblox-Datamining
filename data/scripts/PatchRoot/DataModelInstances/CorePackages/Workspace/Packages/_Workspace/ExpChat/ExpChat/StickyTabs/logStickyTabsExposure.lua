-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:52:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatParent = ExpChat.Parent

local Players = game:GetService("Players")

local IXPServiceWrapper = require(ExpChatParent.IxpServiceWrapper).IXPServiceWrapper
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

local str1 = game:DefineFastString("ExpChatStickyTabsIxpLayer", "User.Communication.SwitchChatTab.HasChatAccess.UserId")

local bool1 = false

local function logStickyTabsExposure(str2: string, str3: string?)
    if bool1 or str2 == str3 then
        return
    end

    local localPlayer = Players.LocalPlayer
    if localPlayer == nil or not isUserChatEnabled(localPlayer.ChatAvailabilityStatus) then
        return
    end
    bool1 = true
    IXPServiceWrapper:LogFlagLinkedUserLayerExposure(str1)
end

return logStickyTabsExposure
