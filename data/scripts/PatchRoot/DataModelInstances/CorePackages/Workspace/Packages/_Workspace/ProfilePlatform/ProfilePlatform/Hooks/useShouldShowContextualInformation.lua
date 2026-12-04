-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")

local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagRemoveMutualFriendsContextualInfo = require(ProfilePlatform.Flags.FFlagRemoveMutualFriendsContextualInfo)

return function(str1: string?): boolean
    local contextualInformation = (useProfileJsonComponent(Enums.Components.UserProfileHeader) or {}).contextualInformation
    local context = contextualInformation and contextualInformation.context

    if not context or context == "None" then
        return false
    end

    if context == Enums.ContextualTypes.Presence and (str1 == Enums.PresenceTypes.Online or str1 == Enums.PresenceTypes.Offline) then
        return false
    end

    if FFlagProfilePlatformAddCurrentlyPlaying
        and str1 == Enums.PresenceTypes.InGame
        and context == Enums.ContextualTypes.Presence
    then
        return false
    end

    return not FFlagRemoveMutualFriendsContextualInfo or context ~= Enums.ContextualTypes.MutualFriends or false
end
