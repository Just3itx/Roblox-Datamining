-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent
local Display = require(InExperienceSideSheetParent.Display)
local _Signals = require(InExperienceSideSheetParent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local getSideSheetDrawerWidth = require(script.Parent.getSideSheetDrawerWidth)
local hasRoomForPeoplePage = require(script.Parent.hasRoomForPeoplePage)

local FFlagClosePeoplePageWhenNoRoomBesideSideSheet = Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu

return function(arg1, num1: number?)
    if arg1 == nil then
        arg1 = false
    end

    local sideSheetDrawerWidth = getSideSheetDrawerWidth(arg1)
    if sideSheetDrawerWidth <= 0 then
        sideSheetDrawerWidth = Constants.NominalSideSheetWidth
    end

    if not FFlagKeepSideSheetOpenBesideMenu then
        if not FFlagClosePeoplePageWhenNoRoomBesideSideSheet or num1 == nil then
            local displayStore = Display.GetDisplayStore(arg1)
            local deviceSafePadding = displayStore.getDeviceSafePadding(arg1)
            num1 = displayStore.getViewportSize(arg1).X - deviceSafePadding.left - deviceSafePadding.right
        end

        return hasRoomForPeoplePage(num1, sideSheetDrawerWidth)
    end

    local displayStore = Display.GetDisplayStore(arg1)
    local deviceSafePadding = displayStore.getDeviceSafePadding(arg1)

    if num1 == nil then
        num1 = displayStore.getViewportSize(arg1).X
    end

    local var1 = sideSheetDrawerWidth + math.max(0, Constants.MenuScreenMargin - deviceSafePadding.left)
    local num2 = math.max(0, Constants.MenuScreenMargin - deviceSafePadding.right)
    return Constants.MinMenuWidthBesideSideSheet * (sideSheetDrawerWidth / Constants.NominalSideSheetWidth) <= num1 - var1 - num2
end
