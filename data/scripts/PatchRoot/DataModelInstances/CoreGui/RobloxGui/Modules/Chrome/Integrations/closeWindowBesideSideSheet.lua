-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:01:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local Service = require(Chrome.Service)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

return function(str1: string)
    local var1 = FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == str1
    if var1 then
        InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
    end

    Service:toggleWindow(str1)

    if var1 then
        InExperienceSideSheet.toggleSideSheet(false)
        InExperienceSideSheet.logSidesheetClosed(InExperienceSideSheet.Analytics.Source.WindowClosed)
    end
end
