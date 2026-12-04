-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:41:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local NotificationsCommonParent = script:FindFirstAncestor("NotificationsCommon").Parent

local FFlagGameInviteEnableJoinForPioneer = require(NotificationsCommonParent.SharedFlags).FFlagGameInviteEnableJoinForPioneer
local isPioneerLaunch = if FFlagGameInviteEnableJoinForPioneer then require(NotificationsCommonParent.PioneerUtils).isPioneerLaunch else nil
local var1 = if FFlagGameInviteEnableJoinForPioneer then isPioneerLaunch() else false

local function isGameInviteJoinForPioneerEnabled()
    return var1
end

return isGameInviteJoinForPioneerEnabled
