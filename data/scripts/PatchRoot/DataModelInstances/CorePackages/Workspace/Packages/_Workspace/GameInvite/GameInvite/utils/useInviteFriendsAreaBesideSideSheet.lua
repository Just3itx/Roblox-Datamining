-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:31:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameInviteParent = script:FindFirstAncestor("GameInvite").Parent

local _Signals = require(GameInviteParent.Signals)
local SignalsReact = require(GameInviteParent.SignalsReact)
local FFlagKeepSideSheetOpenBesideMenu = require(GameInviteParent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

local inviteFriendsBesideSideSheet = require(script.Parent.inviteFriendsBesideSideSheet)

local function getInviteFriendsArea(arg1)
    if FFlagKeepSideSheetOpenBesideMenu then
        return (inviteFriendsBesideSideSheet.getInviteFriendsAreaBesideSideSheet(arg1))
    end

    return nil
end

return function()
    return SignalsReact.useSignalState(getInviteFriendsArea)
end
