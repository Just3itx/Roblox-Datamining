-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local Chrome = require(InExperienceSideSheetParent.Chrome)
local Display = require(InExperienceSideSheetParent.Display)
local InGameMenu = require(InExperienceSideSheetParent.CoreScriptsCommon).Constants.InGameMenu
local _Types = require(InExperienceSideSheetParent.InExperienceSideSheetStore.Types)
local _Signals = require(InExperienceSideSheetParent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)

local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome.Enums.SideSheetOpenBehavior

local function isWindowBesideSideSheet(windowBesideSheet): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return windowBesideSheet == SideSheetOpenBehavior.WindowBesideSheet
end

local vector2 = Vector2.new(
    InGameMenu.HubBarWidth + InGameMenu.HubPaddingX * 2,
    InGameMenu.PageMaxHeight + InGameMenu.HubBarHeight + InGameMenu.HubPaddingBottom
)

local function getInGameMenuMaxSize() -- Luacid: Inlined by compiler; 1 call site recovered
    return vector2
end

local function centerMenuInArea(tbl1: {position: Vector2, size: number}, vector2_2: Vector2)
    local x = math.min(tbl1.size.X, vector2_2.X)
    local y = math.min(tbl1.size.Y, vector2_2.Y)

    return {
        position = Vector2.new(tbl1.position.X + (tbl1.size.X - x) / 2, tbl1.position.Y + (tbl1.size.Y - y) / 2),
        size = Vector2.new(x, y)
    }
end

local function getAreaBesideSideSheet(num1: number, num2: number, arg1)
    if not FFlagKeepSideSheetOpenBesideMenu or arg1 == nil then
        arg1 = false
    end

    local sideSheetVisibility = if FFlagKeepSideSheetOpenBesideMenu then getSideSheetVisibility(arg1) else getSideSheetVisibility()

    if not (sideSheetVisibility and getHasRoomForPeoplePage(arg1, num1)) then
        return nil
    end

    local sideSheetDrawerWidth = getSideSheetDrawerWidth(arg1)
    if sideSheetDrawerWidth <= 0 then
        sideSheetDrawerWidth = Constants.NominalSideSheetWidth
    end

    local var1 = Display.GetDisplayStore(arg1).getDeviceSafePadding(arg1)
    local x = sideSheetDrawerWidth + math.max(0, Constants.MenuScreenMargin - var1.left)
    local num3 = math.max(0, Constants.MenuScreenMargin - var1.right)
    local y = math.max(0, Constants.MenuScreenMargin - var1.top)
    local num4 = math.max(0, Constants.MenuScreenMargin - var1.bottom)
    local tbl1 = {
        position = Vector2.new(x, y),
        size = Vector2.new(math.max(0, num1 - x - num3), math.max(0, num2 - y - num4))
    }
    local vector2_2 = getInGameMenuMaxSize()
    return (centerMenuInArea(tbl1, vector2_2))
end

return {
    doesMenuPageCloseSideSheet = doesMenuPageCloseSideSheet,
    doesMenuStayOpenAloneOnSideSheetRelease = function(bool1: boolean, str1: string?, num1: number?)
        if not bool1 then
            return false
        end
        if doesMenuPageCloseSideSheet(str1) then
            return true
        end
        local bool2 = not getHasRoomForPeoplePage(false)
        return bool2 or num1 ~= nil and num1 > 0 and not getHasRoomForPeoplePage(false, num1)
    end,
    getAreaBesideSideSheet = getAreaBesideSideSheet,
    getBesideSideSheetWindowArea = function(arg1)
        if not FFlagKeepSideSheetOpenBesideMenu or arg1 == nil then
            arg1 = false
        end

        local var1 = Display.GetDisplayStore(arg1).getViewportSize(arg1)
        return (getAreaBesideSideSheet(var1.X, var1.Y, arg1))
    end,
    getInGameMenuMaxSize = getInGameMenuMaxSize,
    getWindowPositionBesideSideSheet = function(windowBesideSheet, uDim2: UDim2, _vector2: Vector2, vector2_2: Vector2): UDim2 | UDim2
        if not isWindowBesideSideSheet(windowBesideSheet) then
            return uDim2
        end

        local areaBesideSideSheet = getAreaBesideSideSheet(vector2_2.X, vector2_2.Y)
        if areaBesideSideSheet == nil then
            return uDim2
        end

        return UDim2.fromOffset(areaBesideSideSheet.position.X, areaBesideSideSheet.position.Y)
    end,
    isWindowBesideSideSheet = isWindowBesideSideSheet,
    shouldCloseSideSheetOnItemActivated = function(closeSheet): boolean
        return not getHasRoomForPeoplePage() or closeSheet == nil or closeSheet == SideSheetOpenBehavior.CloseSheet
    end
}
