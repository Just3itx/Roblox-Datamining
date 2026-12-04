-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local React = require(TrustedFriendCandidatesParent.React)

local TrustedFriendCandidatesSectionView = require(script.Parent.TrustedFriendCandidatesSectionView)
local useTrustedFriendCandidatesSectionViewModel = require(script.Parent.useTrustedFriendCandidatesSectionViewModel)

local function TrustedFriendCandidatesSectionContainer(arg1)
    local var1 = useTrustedFriendCandidatesSectionViewModel(arg1)
    return React.createElement(TrustedFriendCandidatesSectionView, var1)
end

return TrustedFriendCandidatesSectionContainer
