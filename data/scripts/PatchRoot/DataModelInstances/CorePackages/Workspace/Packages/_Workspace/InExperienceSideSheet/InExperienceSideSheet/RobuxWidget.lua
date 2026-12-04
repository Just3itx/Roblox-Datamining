-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local React = require(InExperienceSideSheetParent.React)

local _Chrome = require(InExperienceSideSheetParent.Chrome)
local View = require(InExperienceSideSheetParent.Foundation).View

local useLocalization = require(InExperienceSideSheetParent.Localization).Hooks.useLocalization

local RobuxPill = require(InExperienceSideSheetParent.RobuxPill).RobuxPill

local FFlagSideSheetFocusNav = require(InExperienceSideSheetParent.SharedFlags).FFlagSideSheetFocusNav

local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local useRobuxBalance = require(InExperienceSideSheet.Hooks.useRobuxBalance)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)

local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = require(InExperienceSideSheet.Flags).FFlagSideSheetOpenPeoplePage

return React.memo(function(arg1) -- name: RobuxWidget
    local robuxBalance = useRobuxBalance()

    local var2 = useLocalization({ buyRobux = "IAPExperience.RobuxUpsell.Action.BuyRobux" })

    local tbl1 = FFlagKeepSideSheetOpenBesideMenu and { arg1.onBuyActivated, arg1.sideSheetOpenBehavior } or { arg1.onBuyActivated }
    local onBuyActivated = React.useCallback(function()
        if not FFlagKeepSideSheetOpenBesideMenu
            or sideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(arg1.sideSheetOpenBehavior)
        then
            arg1.onBuyActivated()
            toggleSideSheet(false)
            SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.RobuxWidget)
            return
        end

        local sideSheetConfigStore = GetSideSheetConfigStore(false)
        if sideSheetConfigStore.getWindowShownBesideSideSheet(false) == "in_experience_shop" then
            registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
            return
        end

        if arg1.onBuyActivated() == false then
            return
        end

        if sideSheetConfigStore.getWindowShownBesideSideSheet(false) ~= "in_experience_shop" then
            registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
            sideSheetConfigStore.setWindowShownBesideSideSheet("in_experience_shop")
        end
        if FFlagSideSheetOpenPeoplePage then
            sideSheetConfigStore.setDidSideSheetOpenWithPeoplePage(false)
        end
        registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
    end, tbl1)

    local var4 = if FFlagSideSheetFocusNav then React.useCallback(function(arg2)
        if arg2 and arg1.firstIntegrationToFocusCallback then
            arg1.firstIntegrationToFocusCallback(arg2)
        end
    end, { arg1.firstIntegrationToFocusCallback }) else nil

    local createElement = React.createElement
    local var5 = View
    local tbl2 = {
        tag = "size-full-0 auto-y padding-bottom-medium",
        LayoutOrder = arg1.layoutOrder or 1
    }
    local tbl3 = { RobuxPill = 0 }
    local createElement2 = React.createElement
    local var6 = RobuxPill
    local tbl4 = {
        layoutOrder = 1,
        robuxBalance = robuxBalance,
        buyButtonText = var2.buyRobux,
        onBuyActivated = onBuyActivated,
        isCompact = true,
        ref = 0
    }
    if not FFlagSideSheetFocusNav then
        var4 = nil
    end

    tbl4.ref = var4
    tbl3.RobuxPill = createElement2(var6, tbl4)
    return createElement(var5, tbl2, tbl3)
end)
