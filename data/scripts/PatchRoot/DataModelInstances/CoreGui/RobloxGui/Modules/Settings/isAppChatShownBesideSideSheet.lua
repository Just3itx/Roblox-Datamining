-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local ConnectDropdown = InExperienceSideSheet.Constants.IntegrationIds.ConnectDropdown

return function()
    return FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == ConnectDropdown
end
