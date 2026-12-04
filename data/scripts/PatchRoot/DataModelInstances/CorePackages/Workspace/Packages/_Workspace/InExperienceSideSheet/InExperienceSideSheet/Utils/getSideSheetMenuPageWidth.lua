-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local Display = require(InExperienceSideSheetParent.Display)

local Constants = require(InExperienceSideSheet.Common.Constants)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu

return function(num1: number, num2: number, num3: number)
    local var1 = Constants.MenuScreenMargin * 2
    if FFlagKeepSideSheetOpenBesideMenu then
        local var2 = Display.GetDisplayStore(false).getDeviceSafePadding(false)
        var1 = math.max(0, Constants.MenuScreenMargin - var2.left) + math.max(0, Constants.MenuScreenMargin - var2.right)
    end
    return num1 - num2 - var1 - num3
end
