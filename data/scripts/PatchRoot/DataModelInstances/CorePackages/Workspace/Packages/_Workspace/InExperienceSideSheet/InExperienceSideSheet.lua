-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local _Chrome = require(scriptParent.Chrome)
local _Signals = require(scriptParent.Signals)
local createLazyComponent = require(scriptParent.RoactUtils).Components.createLazyComponent

local toggleSideSheet = require(script.Utils.toggleSideSheet)
local getSideSheetVisibility = require(script.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(script.Utils.registerInGameMenuPeoplePageActions)
local registerSideSheetIntegrations = require(script.Utils.registerSideSheetIntegrations)
local setIsRespawnEnabled = require(script.Utils.setIsRespawnEnabled)
local Enums = require(script.Common.Enums)
local Constants = require(script.Common.Constants)
local Flags = require(script.Flags)
local SideSheet = require(script.SideSheet)
local AccountUpsell = require(script.Components.AccountUpsell)

return {
    Enums = Enums,
    Constants = Constants,
    Analytics = require(script.Analytics.AnalyticsConstants),
    Flags = Flags,
    SideSheet = SideSheet,
    AccountUpsell = AccountUpsell,
    RobuxWidget = createLazyComponent(function()
        return require(script.RobuxWidget)
    end),
    toggleSideSheet = toggleSideSheet,
    getDidSideSheetOpenWithPeoplePage = function(arg1)
        return require(script.Utils.getDidSideSheetOpenWithPeoplePage)(arg1)
    end,
    setDidSideSheetOpenWithPeoplePage = function(bool1: boolean)
        require(script.Stores.GetSideSheetConfigStore)(false).setDidSideSheetOpenWithPeoplePage(bool1)
    end,
    getHasRoomForPeoplePage = function(arg1, num1: number?)
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.getHasRoomForPeoplePage)(arg1, num1)
        end
        return require(script.Utils.getHasRoomForPeoplePage)()
    end,
    getIsPeoplePageOpen = function(arg1)
        return require(script.Utils.getIsPeoplePageOpen)(arg1)
    end,
    getSideSheetAnimationDuration = function()
        return require(script.Utils.getSideSheetAnimationDuration)()
    end,
    getSideSheetDrawerWidth = function(arg1)
        return require(script.Utils.getSideSheetDrawerWidth)(arg1)
    end,
    getSideSheetMenuPageHeight = function(num1: number, num2: number)
        return require(script.Utils.getSideSheetMenuPageHeight)(num1, num2)
    end,
    getSideSheetMenuPageWidth = function(num1: number, num2: number, num3: number)
        return require(script.Utils.getSideSheetMenuPageWidth)(num1, num2, num3)
    end,
    getSideSheetVisibility = getSideSheetVisibility,
    registerInGameMenuPeoplePageActions = registerInGameMenuPeoplePageActions,
    registerSideSheetIntegrations = registerSideSheetIntegrations,
    setupInGameMenuPeoplePageActions = function(tbl1)
        require(script.Utils.setupInGameMenuPeoplePageActions)(tbl1)
    end,
    setupPeoplePageOpenTracking = function(tbl1)
        require(script.Utils.setupPeoplePageOpenTracking)(tbl1)
    end,
    closePeoplePageWhenNoRoomBesideSideSheet = function(num1: number)
        return require(script.Utils.closePeoplePageWhenNoRoomBesideSideSheet)(num1)
    end,
    doesMenuPageCloseSideSheet = function(str1: string?)
        return require(script.Utils.doesMenuPageCloseSideSheet)(str1)
    end,
    doesMenuStayOpenAloneOnSideSheetRelease = function(bool1: boolean, str1: string?, num1: number?)
        return require(script.Utils.sideSheetBesideMenuPolicy).doesMenuStayOpenAloneOnSideSheetRelease(bool1, str1, num1)
    end,
    getAreaBesideSideSheet = function(num1: number, num2: number, arg1)
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(num1, num2, arg1)
        end
        return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(num1, num2)
    end,
    getBesideSideSheetWindowArea = function(arg1)
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea(arg1)
        end
        return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea()
    end,
    getClaimedWindowAreaBesideSideSheet = function(str1: string, arg1)
        return require(scriptParent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(str1, arg1)
    end,
    getWindowPositionBesideSideSheet = function(arg1, uDim2: UDim2, vector2: Vector2, vector2_2: Vector2)
        return require(script.Utils.sideSheetBesideMenuPolicy).getWindowPositionBesideSideSheet(arg1, uDim2, vector2, vector2_2)
    end,
    getWindowShownBesideSideSheet = function(arg1)
        return require(scriptParent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet(arg1)
    end,
    isWindowBesideSideSheet = function(arg1)
        return require(script.Utils.sideSheetBesideMenuPolicy).isWindowBesideSideSheet(arg1)
    end,
    getIsMenuShownBesideSideSheet = function(arg1)
        return require(script.Stores.GetSideSheetConfigStore)(arg1).getIsMenuShownBesideSideSheet(arg1)
    end,
    setIsMenuShownBesideSideSheet = function(bool1: boolean)
        require(script.Stores.GetSideSheetConfigStore)(false).setIsMenuShownBesideSideSheet(bool1)
    end,
    setWindowShownBesideSideSheet = function(str1: string?)
        require(scriptParent.InExperienceSideSheetStore.windowShownBesideSideSheet).setWindowShownBesideSideSheet(str1)
    end,
    setupMenuBesideSideSheet = function(tbl1)
        require(script.Utils.setupMenuBesideSideSheet)(tbl1)
    end,
    setIsRespawnEnabled = setIsRespawnEnabled,
    logSidesheetClosed = function(str1: string)
        require(script.Analytics.SidesheetAnalytics).logSidesheetClosed(str1)
    end,
    shouldDismissPairedSideSheetAfterInvite = function(bool1: boolean, bool2: boolean, bool3: boolean)
        return require(script.Utils.shouldDismissPairedSideSheetAfterInvite)(bool1, bool2, bool3)
    end,
    ["jest.config"] = script["jest.config"]
}
