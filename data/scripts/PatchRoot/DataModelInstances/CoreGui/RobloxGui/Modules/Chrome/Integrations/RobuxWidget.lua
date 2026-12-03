-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableSideSheetRobuxWidget = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior

local function isShopWindowOpen(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return not (Service:integrations()[Constants.IN_EXPERIENCE_SHOP_ID] == nil)
        and Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
end

local function openShop()
    if not (Service:isIntegrationValid(Constants.IN_EXPERIENCE_SHOP_ID) or FFlagHideHeaderForBuyRobuxInExperienceShop) then
        return not FFlagKeepSideSheetOpenBesideMenu and nil
    end

    if FFlagHideHeaderForBuyRobuxInExperienceShop then
        InExperienceShop.setOpenedFromBuyRobux(true)
    end

    if not (if FFlagKeepSideSheetOpenBesideMenu then isShopWindowOpen() else Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)) then
        InExperienceShop.requestOpenToRobuxTab()
    end
    if FFlagLogFreeTrialDotAndMenuItemClick then
        require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).beginOutsideTrialIndicator()
    end
    Service:activate(Constants.IN_EXPERIENCE_SHOP_ID)
    if FFlagLogFreeTrialDotAndMenuItemClick then
        require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).finishOutsideTrialIndicator()
    end
    if FFlagKeepSideSheetOpenBesideMenu then
        return (isShopWindowOpen())
    end

    return nil
end

local function RobuxWidgetIntegration(arg1)
    return React.createElement(InExperienceSideSheet.RobuxWidget, {
        layoutOrder = arg1.layoutOrder,
        placement = arg1.placement,
        sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then arg1.sideSheetOpenBehavior else nil,
        onBuyActivated = openShop,
        firstIntegrationToFocusCallback = arg1.firstIntegrationToFocusCallback
    })
end

local var1

if FFlagEnableSideSheetRobuxWidget and isSideSheetEnabled then
    local tbl1 = {
        id = "RobuxWidget",
        label = "Feature.Catalog.Label.BuyRobux",
        activated = function() end,
        initialAvailability = Service.AvailabilitySignal.Available,
        sideSheetPlacement = Chrome2.Enums.SideSheetPlacement.ScrollableContentTop,
        sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.WindowBesideSheet else nil,
        components = { Widget = RobuxWidgetIntegration }
    }
    var1 = Service:register(tbl1)
else
    var1 = nil
end

return var1 or {}
