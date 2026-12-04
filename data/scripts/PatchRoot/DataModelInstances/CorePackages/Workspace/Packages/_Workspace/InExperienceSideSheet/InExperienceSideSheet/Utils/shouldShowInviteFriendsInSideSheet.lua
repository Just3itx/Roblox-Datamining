-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")

local InviteFriends = require(InExperienceSideSheet.Common.Constants).IntegrationIds.InviteFriends

return function(str1: string, bool1: boolean, bool2: boolean): boolean
    return not (str1 == InviteFriends) or not (bool1 and bool2)
end
