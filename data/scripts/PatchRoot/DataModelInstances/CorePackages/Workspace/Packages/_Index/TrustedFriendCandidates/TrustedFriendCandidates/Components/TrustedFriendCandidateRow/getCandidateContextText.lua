-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local ProfileInsights = require(TrustedFriendCandidatesParent.ProfileInsights)
local SocialCommon = require(TrustedFriendCandidatesParent.SocialCommon)
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText

local getFriendRequestOriginText = ProfileInsights.Formatters.getFriendRequestOriginText
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function getCandidateContextText(arg1, localized)
    local rankedInsightKeys = if arg1 then arg1.rankedInsightKeys else nil
    local rankedInsightKey = if rankedInsightKeys then rankedInsightKeys[1] else nil

    if arg1 == nil or rankedInsightKey == nil then
        return nil, nil
    end

    if rankedInsightKey == "mutualFriends" then
        local mutualFriendsLen = #arg1.mutualFriends
        if mutualFriendsLen > 0 then
            return getMutualFriendsText({ mutualFriendsCount = mutualFriendsLen, localized = localized }), ContextualInfoTypes.MutualFriends
        end
    elseif rankedInsightKey == "friendRequestOriginSource" then
        local friendRequestOriginText = getFriendRequestOriginText(arg1.friendRequestOriginSource, localized)
        if friendRequestOriginText then
            return friendRequestOriginText, ContextualInfoTypes.FriendRequestOrigin
        end
    end

    return nil, nil
end

return getCandidateContextText
