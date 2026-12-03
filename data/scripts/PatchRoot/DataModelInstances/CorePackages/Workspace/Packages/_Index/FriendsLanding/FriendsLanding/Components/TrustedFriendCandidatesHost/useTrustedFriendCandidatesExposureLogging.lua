-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:42:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local FriendsLandingParent = FriendsLanding.Parent

local React = require(FriendsLandingParent.React)
local IXPServiceWrapper = require(FriendsLandingParent.IXPServiceWrapper).IXPServiceWrapper

local FStringTrustedFriendCandidatesSectionIxpLayer = require(FriendsLanding.Flags.FStringTrustedFriendCandidatesSectionIxpLayer)

local function useTrustedFriendCandidatesExposureLogging(bool1: boolean?)
    React.useEffect(function()
        if bool1 then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringTrustedFriendCandidatesSectionIxpLayer)
        end
    end, { bool1 })
end

return useTrustedFriendCandidatesExposureLogging
