-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatformParent = script:FindFirstAncestor("ProfilePlatform").Parent

local DataHydration = require(ProfilePlatformParent.DataHydration)

local function notifyCommunityMembershipChanged()
    DataHydration.Group.getGroupInfoStore(false).notifyMembershipChanged()
end

return notifyCommunityMembershipChanged
