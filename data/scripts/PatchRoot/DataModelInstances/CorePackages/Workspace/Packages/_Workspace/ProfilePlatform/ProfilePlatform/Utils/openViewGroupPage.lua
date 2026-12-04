-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ProfilePlatformParent = ProfilePlatform.Parent
local AppPage = require(ProfilePlatformParent.RobloxAppEnums).AppPage
local NavigateDown = require(ProfilePlatformParent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(ProfilePlatformParent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(ProfilePlatformParent.RobloxAppNavigation).NavigationCommands else nil
local navigateToGroupPage = require(ProfilePlatform.Utils.navigateToGroupPage)

local function openViewGroupPage(arg1, callback: (...any) -> (...any))
    if FFlagEnableGroupSidebarSdui and arg1.name == AppPage.Groups then
        navigateToGroupPage(arg1, callback)
    elseif FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(arg1))
    else
        callback(NavigateDown(arg1))
    end
end

return openViewGroupPage
