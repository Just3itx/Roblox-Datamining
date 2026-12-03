-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:52:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CallPip = require(CorePackages.Workspace.Packages.FriendsCalling.CallPip)
local CallPipDisplayOrder = require(CorePackages.Workspace.Packages.FriendsCalling.CallPipDisplayOrder)
local FFlagFriendsCallingCallPip = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPip)

local FriendsCallingExternalContext = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingExternalContext)

local VoiceCallReceivedEventReceiver = require(CorePackages.Workspace.Packages.FriendsCalling.VoiceCallReceivedEventReceiver)

local FriendsCalling = Instance.new("Folder")
FriendsCalling.Name = "FriendsCalling"
FriendsCalling.Parent = CoreGui

local host = {
    displayOrder = CallPipDisplayOrder.InExperience,
    isInExperience = true,
    followsAppColorMode = false
}
local element

if FFlagFriendsCallingCallPip then
    local robloxGui = CoreGui:WaitForChild("RobloxGui")
    local default = require(robloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

    element = React.createElement(function() -- name: InExperienceCallPip
        local tryMuteExperienceVoice = React.useCallback(function(bool1: boolean?)
            local var1 = if bool1 then "FriendsCallingUnmute" else nil
            local micManager = default:GetMicManager()
            if micManager and not micManager:HasConsumer("voice_chat") and micManager:GetConsumerCount() > 0 then
                if micManager.localMuted == false then
                    micManager:SetMicActiveForAllConsumers(false, var1)
                end
                return
            end

            if default.service ~= nil and default.localMuted == false then
                default:ToggleMic(var1)
            end

            if micManager and micManager.localMuted ~= nil and micManager:GetConsumerCount() > 1 then
                micManager:SetMicActiveForAllConsumers(false)
            end
        end, {})
        local value = React.useMemo(function()
            return { tryMuteExperienceVoice = tryMuteExperienceVoice }
        end, { tryMuteExperienceVoice })

        return React.createElement(
            FriendsCallingExternalContext.Context.Provider,
            { value = value },
            {
                CallPip = React.createElement(CallPip, { host = host })
            }
        )
    end)
else
    element = nil
end

ReactRoblox.createRoot(FriendsCalling):render(
    React.createElement(
        React.Fragment,
        nil,
        {
            CallPip = element,
            VoiceCallReceivedEventReceiver = React.createElement(VoiceCallReceivedEventReceiver)
        }
    )
)
