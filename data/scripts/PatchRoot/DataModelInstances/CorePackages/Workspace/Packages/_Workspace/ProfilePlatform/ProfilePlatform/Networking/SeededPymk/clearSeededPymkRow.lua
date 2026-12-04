-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatformParent = script:FindFirstAncestor("ProfilePlatform").Parent

local getSduiApiStore = require(ProfilePlatformParent.SduiSharedUtilities).getSduiApiStore
local FriendRecommendations = require(ProfilePlatformParent.DataHydration.FriendsRecommendations).FriendRecommendations

local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)

local FFlagSduiReleaseSearchResultsPageState = require(ProfilePlatformParent.SharedFlags).FFlagSduiReleaseSearchResultsPageState

local function clearSeededPymkRow(str1: string, str2: string)
    local seededPymkConfigKey = getSeededPymkConfigKey(str1, str2)
    FriendRecommendations.disposeStore(seededPymkConfigKey)
    if FFlagSduiReleaseSearchResultsPageState then
        getSduiApiStore().releaseConfigKey(seededPymkConfigKey)
    end
end

return clearSeededPymkRow
