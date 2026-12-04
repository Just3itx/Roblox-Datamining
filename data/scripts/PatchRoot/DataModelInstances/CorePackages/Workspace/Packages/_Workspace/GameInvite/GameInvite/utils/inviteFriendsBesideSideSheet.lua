-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:31:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameInviteParent = script:FindFirstAncestor("GameInvite").Parent

local _Signals = require(GameInviteParent.Signals)

local function getInviteFriendsIntegrationId() -- Luacid: Inlined by compiler; 4 call sites recovered
    return require(GameInviteParent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends
end

local function getSideSheetStore() -- Luacid: Inlined by compiler; 3 call sites recovered
    return require(GameInviteParent.InExperienceSideSheetStore.GetSideSheetStore)(false)
end

local function isInviteFriendsClaimedBesideSideSheet(): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return getSideSheetStore().getWindowShownBesideSideSheet(false) == getInviteFriendsIntegrationId()
end

return {
    getInviteFriendsAreaBesideSideSheet = function(arg1)
        return require(GameInviteParent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(
            getInviteFriendsIntegrationId(),
            arg1
        )
    end,
    isInviteFriendsClaimedBesideSideSheet = isInviteFriendsClaimedBesideSideSheet,
    releaseInviteFriendsBesideSideSheet = function()
        local inviteClosed = require(GameInviteParent.InExperienceSideSheetStore.AnalyticsConstants).Source.InviteClosed
        require(GameInviteParent.InExperienceSideSheetStore.releaseWindowBesideSideSheet)(
            getInviteFriendsIntegrationId(),
            inviteClosed
        )
    end,
    dropInviteFriendsClaimBesideSideSheet = function()
        if isInviteFriendsClaimedBesideSideSheet() then
            getSideSheetStore().setWindowShownBesideSideSheet(nil)
        end
    end
}
