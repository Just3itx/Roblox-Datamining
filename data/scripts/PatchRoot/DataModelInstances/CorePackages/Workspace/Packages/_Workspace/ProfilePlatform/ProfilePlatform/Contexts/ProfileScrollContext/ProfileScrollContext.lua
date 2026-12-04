-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:12Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatformParent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(ProfilePlatformParent.React)
local _PeekViewState = require(ProfilePlatformParent.PeekView).PeekViewState
local FFlagProfileInspectAvatarSlideIn = require(ProfilePlatformParent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(ProfilePlatformParent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformSeededPymk = require(ProfilePlatformParent.SharedFlags).FFlagProfilePlatformSeededPymk

return (React.createContext({
    scrollY = 0,
    setAbsoluteYPosition = function() end,
    peekViewOpenPercent = 0,
    setPeekViewOpenPercent = function() end,
    isPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then true elseif FFlagProfileInspectAvatarShopChip then true else nil,
    setIsPeekViewFullyOpen = (FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip) and function() end or nil,
    setPeekViewState = FFlagProfilePlatformSeededPymk and function() end or nil,
    requestFullView = FFlagProfilePlatformSeededPymk and function() end or nil
}))
