-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local ProfileInsightsStore = require(TrustedFriendCandidatesParent.DataHydration.ProfileInsights).ProfileInsightsStore

local function readCandidateProfileInsight(str1: string)
    return ProfileInsightsStore.get().GetProfileInsight(str1, { rankingStrategy = "tf_candidates" })
end

return readCandidateProfileInsight
