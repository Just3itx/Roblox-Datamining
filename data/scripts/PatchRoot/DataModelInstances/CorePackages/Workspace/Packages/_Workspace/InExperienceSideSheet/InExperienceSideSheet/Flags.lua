-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:41Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceSideSheetParent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local SharedFlags = require(InExperienceSideSheetParent.SharedFlags)

return {
    FFlagClosePeoplePageWhenNoRoomBesideSideSheet = require(script.FFlagClosePeoplePageWhenNoRoomBesideSideSheet),
    FFlagMountUnmountSideSheet = require(script.FFlagMountUnmountSideSheet),
    FFlagSideSheetEmphasizeLeave = require(script.FFlagSideSheetEmphasizeLeave),
    FFlagSideSheetFullWidthScrollView = require(script.FFlagSideSheetFullWidthScrollView),
    FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu,
    FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage,
    FFlagSideSheetOpenPeoplePageRestoreChat = game:DefineFastFlag("SideSheetOpenPeoplePageRestoreChat2", false),
    FFlagPioneerLogoutButtonLabel = game:DefineFastFlag("PioneerLogoutButtonLabel", false),
    FFlagPioneerSwitchServerNextToRespawn = game:DefineFastFlag("PioneerSwitchServerNextToRespawn", false)
}
