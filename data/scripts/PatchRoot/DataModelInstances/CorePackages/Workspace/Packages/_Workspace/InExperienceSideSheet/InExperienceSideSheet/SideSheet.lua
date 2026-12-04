-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local Chrome = require(InExperienceSideSheetParent.Chrome)
local CoreScriptsCommon = require(InExperienceSideSheetParent.CoreScriptsCommon)
local Display = require(InExperienceSideSheetParent.Display)
local Drawer = require(InExperienceSideSheetParent.Drawer)
local FocusNavigationUtils = require(InExperienceSideSheetParent.FocusNavigationUtils)
local Foundation = require(InExperienceSideSheetParent.Foundation)
local isPioneerLaunch = require(InExperienceSideSheetParent.PioneerUtils).isPioneerLaunch
local React = require(InExperienceSideSheetParent.React)
local ReactRoblox = require(InExperienceSideSheetParent.ReactRoblox)
local Responsive = require(InExperienceSideSheetParent.Responsive)
local Signals = require(InExperienceSideSheetParent.Signals)
local SignalsReact = require(InExperienceSideSheetParent.SignalsReact)
local SwitchServer = require(InExperienceSideSheetParent.SwitchServer)

local Divider = Foundation.Divider
local DrawerContainer = Drawer.DrawerContainer
local ExperienceDetailsRow = require(InExperienceSideSheet.Components.ExperienceDetailsRow)
local Footer = require(InExperienceSideSheet.Components.Footer)
local UserProfileRow = require(InExperienceSideSheet.Components.UserProfileRow)
local ScrollView = Foundation.ScrollView
local SideSheetWidgetList = require(InExperienceSideSheet.Components.SideSheetWidgetList)
local VerticalList = require(InExperienceSideSheet.Components.VerticalList)
local View = Foundation.View
local FocusRoot = FocusNavigationUtils.FocusRoot
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)

local useDrawerShouldMount = Drawer.Hooks.useDrawerShouldMount
local useScaledValue = Foundation.Hooks.useScaledValue
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens
local useBackgroundStyle = require(InExperienceSideSheet.Hooks.useBackgroundStyle)
local useSideSheetFocusNavScrollViewAnimation = require(InExperienceSideSheet.Hooks.useSideSheetFocusNavScrollViewAnimation)

local Constants = require(InExperienceSideSheet.Common.Constants)

local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore

local wrapWithProviders = require(InExperienceSideSheet.Utils.wrapWithProviders)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local getDidSideSheetOpenWithPeoplePage = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getIsPeoplePageOpen = require(InExperienceSideSheet.Utils.getIsPeoplePageOpen)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local nextWrappedInteger = require(InExperienceSideSheetParent.AppCommonLib).nextWrappedInteger
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)

local Flags = require(InExperienceSideSheet.Flags)
local SharedFlags = require(InExperienceSideSheetParent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagMountUnmountSideSheet = Flags.FFlagMountUnmountSideSheet
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage
local FFlagSideSheetOpenPeoplePageRestoreChat = Flags.FFlagSideSheetOpenPeoplePageRestoreChat
local FFlagSideSheetFullWidthScrollView = Flags.FFlagSideSheetFullWidthScrollView
local FFlagSideSheetUnifiedMenuOrder = SharedFlags.FFlagSideSheetUnifiedMenuOrder
local FFlagEnableSideSheetWidgets = SharedFlags.FFlagEnableSideSheetWidgets
local FFlagSideSheetFocusNav = SharedFlags.FFlagSideSheetFocusNav
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagUseAnimateScrollViewToSelectionHelper = SharedFlags.FFlagUseAnimateScrollViewToSelectionHelper
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local var1 = FFlagEnableSideSheetWidgets or isPioneerLaunch()
local WhatsNewAnchor = if FFlagEnableWhatsNew then require(InExperienceSideSheetParent.WhatsNew).WhatsNewAnchor else nil
local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry

local tbl1 = {
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D
}

local tbl2 = {
    ExperienceDetails = 0,
    HeaderDivider = 1,
    TopWidgets = 2,
    PrimaryList = if var1 then 3 else 2,
    ListDivider = if var1 then 4 else 3,
    SecondaryList = if var1 then 5 else 4,
    BottomWidgets = if var1 then 6 else 5
}

local module = ({})

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local MouseIconOverrideService = CoreScriptsCommon.MouseIconOverrideService

local usePreferredInput = Responsive.usePreferredInput

local function getDeviceSafePadding(arg1)
    return Display.GetDisplayStore(arg1).getDeviceSafePadding(arg1)
end

local function getIsMenuShownBesideSideSheet(arg1)
    return GetSideSheetConfigStore(false).getIsMenuShownBesideSideSheet(arg1)
end

local function getIsWindowShownBesideSideSheet(arg1): boolean
    return GetSideSheetConfigStore(false).getWindowShownBesideSideSheet(arg1) ~= nil
end

local function getAboveFoldIntegrations(arg1)
    return GetIntegrationsStore(arg1).getAboveFoldIntegrations(arg1)
end

local function getBelowFoldIntegrations(arg1)
    return GetIntegrationsStore(arg1).getBelowFoldIntegrations(arg1)
end

local function getScrollableContentTopWidgetIntegrations(arg1)
    return GetIntegrationsStore(arg1).getScrollableContentTopWidgetIntegrations(arg1)
end

local function getScrollableContentBottomWidgetIntegrations(arg1)
    return GetIntegrationsStore(arg1).getScrollableContentBottomWidgetIntegrations(arg1)
end

local useFocusGuiObject = if FFlagSideSheetFocusNav then require(InExperienceSideSheetParent.ReactFocusNavigation).useFocusGuiObject else nil

local root = nil
local function SideSheetContent(tbl3)
    local menuWidth = useScaledValue(320)
    local styleSheet = useStyleSheet()
    local var4 = if FFlagSideSheetFullWidthScrollView then useTokens() else nil
    local backgroundStyle = useBackgroundStyle()
    local var6 = SignalsReact.useSignalState(getDeviceSafePadding)
    local var7 = not FFlagMountUnmountSideSheet or useDrawerShouldMount()
    local var8 = if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then SignalsReact.useSignalState(getSideSheetVisibility) else false
    local var9 = if FFlagSideSheetOpenPeoplePage then SignalsReact.useSignalState(getIsPeoplePageOpen) else false
    local var10 = (if FFlagSideSheetOpenPeoplePage then SignalsReact.useSignalState(getDidSideSheetOpenWithPeoplePage) else false)
        and var8
        and var9
    local var11 = if FFlagKeepSideSheetOpenBesideMenu then SignalsReact.useSignalState(getHasRoomForPeoplePage) else false
    local var12 = if FFlagKeepSideSheetOpenBesideMenu then SignalsReact.useSignalState(getIsMenuShownBesideSideSheet) else false
    local var13 = if FFlagKeepSideSheetOpenBesideMenu then SignalsReact.useSignalState(getIsWindowShownBesideSideSheet) else false
    local var14

    if FFlagKeepSideSheetOpenBesideMenu then
        var10 = var10 or var8 and (var12 or var13)
        var14 = var10 or var8 and var11
    else
        var14 = var10
    end

    local var15 = SignalsReact.useSignalState(getScrollableContentTopWidgetIntegrations)
    local var16 = var1 and #var15 > 0

    local onDrawerClosedAnalytics = React.useCallback(function(arg1)
        SidesheetAnalytics.logSidesheetClosed(arg1.source)
    end, {})

    local var18 = nil
    local var19 = nil
    local var20 = nil
    local var21

    if FFlagSideSheetFocusNav then
        var18 = React.useRef(nil)
        var19 = useFocusGuiObject()
        var20 = useLastInputMode()
        var21 = React.useCallback(function(arg1)
            if var20 == "Focus" and var18 and var18.current == false then
                var18.current = true
                var19(arg1)
            end
        end, { var19, var20 })
    else
        var21 = nil
    end

    local var22 = React.useRef(false)
    local var23 = if FFlagSideSheetOpenPeoplePageRestoreChat then React.useRef(nil) else nil
    local var24 = if FFlagSideSheetOpenPeoplePageRestoreChat then React.useRef(false) else nil
    local var25 = if FFlagSideSheetOpenPeoplePageRestoreChat then React.useRef(0) else nil
    local var26 = React.useRef(false)
    local var27 = usePreferredInput()

    local var28 = React.useRef(false)

    React.useEffect(function()
        local effect = Signals.createEffect(function(arg1)
            local sideSheetVisibility = getSideSheetVisibility(arg1)

            if FFlagSideSheetOpenPeoplePageRestoreChat
                and tbl3.ChatSelector
                and sideSheetVisibility
                and not (var23.current or var24.current)
            then
                local current = tbl3.ChatSelector:GetVisibility()
                if GuiService.MenuIsOpen and not current then
                    var22.current = UserSettings().GameSettings.ChatVisible
                else
                    var22.current = current
                end
            end

            GuiService:SetMenuIsOpen(sideSheetVisibility, "InExperienceSideSheet")

            if not FFlagSideSheetOpenPeoplePageRestoreChat or not tbl3.ChatSelector then
                return
            end

            if sideSheetVisibility then
                var25.current = nextWrappedInteger(var25.current)
                var24.current = false
                if var23.current then
                    var23.current:Disconnect()
                    var23.current = nil
                end
                tbl3.ChatSelector:SetVisible(false)
                return
            end
            if not var22.current or var23.current or var24.current then
                return
            end
            local function restoreChat() -- Luacid: Inlined by compiler; 2 call sites recovered
                if var23.current then
                    var23.current:Disconnect()
                end
                var23.current = nil
                var24.current = false
                tbl3.ChatSelector:SetVisible(true)
                var22.current = false
            end

            if not GuiService.MenuIsOpen then
                restoreChat()
                return
            end

            var23.current = GuiService.MenuClosed:Once(function()
                local current = var25.current
                var24.current = true
                if var23.current then
                    var23.current:Disconnect()
                    var23.current = nil
                end
                task.defer(function()
                    if var25.current ~= current or getSideSheetVisibility() then
                        var24.current = false
                        return
                    end

                    restoreChat()
                end)
            end)
        end)

        return function()
            effect()
            if FFlagSideSheetOpenPeoplePageRestoreChat then
                var25.current = nextWrappedInteger(var25.current)
                var24.current = false
            end
            if FFlagSideSheetOpenPeoplePageRestoreChat and var23.current then
                var23.current:Disconnect()
                var23.current = nil
            end

            if GuiService.MenuIsOpen then
                GuiService:SetMenuIsOpen(false, "InExperienceSideSheet")
            end
        end
    end, { if FFlagSideSheetOpenPeoplePageRestoreChat then tbl3.ChatSelector else nil })

    React.useEffect(function()
        local effect = Signals.createEffect(function(arg1)
            local sideSheetVisibility = getSideSheetVisibility(arg1)

            if not FFlagSideSheetOpenPeoplePageRestoreChat and tbl3.ChatSelector then
                if sideSheetVisibility then
                    var22.current = tbl3.ChatSelector:GetVisibility()
                    tbl3.ChatSelector:SetVisible(false)
                elseif var22.current then
                    tbl3.ChatSelector:SetVisible(true)
                    var22.current = false
                end
            end

            if var27 == Responsive.Input.Pointer then
                if sideSheetVisibility and not var26.current then
                    MouseIconOverrideService.push("InExperienceSideSheet", Enum.OverrideMouseIconBehavior.ForceShow)
                    var26.current = true
                elseif not sideSheetVisibility and var26.current then
                    MouseIconOverrideService.pop("InExperienceSideSheet")
                    var26.current = false
                end
            end

            if FFlagSideSheetFocusNav then
                if sideSheetVisibility then
                    var18.current = false
                else
                    var18.current = nil
                end
            end

            if sideSheetVisibility
                and (FFlagShowSwitchServerButton or isPioneerLaunch())
                and GetSwitchServerStore(arg1).shouldEnableSwitchServer(arg1)
                and not var28.current
            then
                var28.current = true
                SwitchServerTelemetry.sendSwitchServerButtonActions({ event_type = "impression" })
            end
        end)

        local connection = if tbl3.ChatSelector then tbl3.ChatSelector.VisibilityStateChanged:connect(function(arg1)
            if getSideSheetVisibility() and arg1 then
                var22.current = false
            end
        end) else nil

        return function()
            effect()
            if connection ~= nil then
                connection:disconnect()
            end
        end
    end, { tbl3.ChatSelector, var27 })

    if FFlagSideSheetFocusNav then
        React.useEffect(function()
            ContextActionService:BindCoreAction("SideSheetBlockInputAction", function(_, userInputState, _)
                if userInputState == Enum.UserInputState.Begin then
                    if var18.current == nil then
                        return Enum.ContextActionResult.Pass
                    end

                    return Enum.ContextActionResult.Sink
                end

                return Enum.ContextActionResult.Pass
            end, false, unpack(tbl1))

            ContextActionService:BindCoreAction("SideSheetSinkR2Action", function(_, _, _): Enum.ContextActionResult
                return if getSideSheetVisibility() then Enum.ContextActionResult.Sink else Enum.ContextActionResult.Pass
            end, false, Enum.KeyCode.ButtonR2)

            ContextActionService:BindCoreAction("SideSheetCloseAction", function(_, userInputState, _)
                if (FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu) and userInputState ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass
                end
                if not getSideSheetVisibility() then
                    return Enum.ContextActionResult.Pass
                end

                toggleSideSheet(false)
                return Enum.ContextActionResult.Sink
            end, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)

            return function()
                ContextActionService:UnbindCoreAction("SideSheetBlockInputAction")
                ContextActionService:UnbindCoreAction("SideSheetSinkR2Action")
                ContextActionService:UnbindCoreAction("SideSheetCloseAction")
            end
        end, {})
    end

    local var29 = if FFlagSideSheetFocusNav and FFlagUseAnimateScrollViewToSelectionHelper then useSideSheetFocusNavScrollViewAnimation() else nil
    local left = if FFlagKeepSideSheetOpenBesideMenu then math.max(0, var6.left - Constants.MenuScreenMargin) else var6.left
    local top = var6.top
    local bottom = var6.bottom

    if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
        React.useEffect(function()
            GetSideSheetConfigStore(false).setSideSheetDrawerWidth(menuWidth)
        end, { menuWidth })
    end

    if FFlagSideSheetOpenPeoplePage then
        React.useEffect(function(): (() -> ())?
            return if var8 then function()
                closePeoplePageOpenedWithSideSheet()
            end else nil
        end, { var8 })
    end

    if FFlagKeepSideSheetOpenBesideMenu then
        React.useEffect(function()
            return require(InExperienceSideSheet.Utils.publishClaimedWindowArea)()
        end, {})

        React.useEffect(function(): (() -> ())?
            return if var8 then function()
                registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
                registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
            end else nil
        end, { var8 })

        React.useEffect(function()
            if var8 and var13 and not var11 then
                GetSideSheetConfigStore(false).setWindowShownBesideSideSheet(nil)
                toggleSideSheet(false)
                SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.NoRoom)
            end
        end, { var11, var8, var13 })
    end

    if not var7 then
        return nil
    end

    local headerRow = if isPioneerLaunch() then React.createElement(UserProfileRow, { layoutOrder = tbl2.ExperienceDetails }) else React.createElement(ExperienceDetailsRow, { layoutOrder = tbl2.ExperienceDetails })
    local var30 = FFlagSideSheetUnifiedMenuOrder

    local tbl4 = {
        Padding = if FFlagSideSheetFullWidthScrollView then React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, var4.Padding.XLarge),
                PaddingRight = UDim.new(0, var4.Padding.XLarge)
            }
        ) else nil,
        HeaderRow = headerRow,
        HeaderDivider = if var16 then nil else React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = tbl2.HeaderDivider
            },
            {
                Divider = React.createElement(Divider)
            }
        ),
        TopWidgets = if var1 then React.createElement(SideSheetWidgetList, {
            integrationsGetter = getScrollableContentTopWidgetIntegrations,
            layoutOrder = tbl2.TopWidgets,
            placement = Chrome.Enums.SideSheetPlacement.ScrollableContentTop,
            firstIntegrationToFocusCallback = if FFlagSideSheetFocusNav and var16 then var21 else nil
        }) else nil,
        AboveFoldList = React.createElement(VerticalList, {
            layoutOrder = tbl2.PrimaryList,
            integrationsGetter = getAboveFoldIntegrations,
            firstIntegrationToFocusCallback = if FFlagSideSheetFocusNav and not (var16 or var30) then var21 else nil,
            allowRightFocusEscape = var10
        }),
        FoldDivider = if var30 then nil else React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-y-xxlarge",
                LayoutOrder = tbl2.ListDivider
            },
            {
                Divider = React.createElement(Divider)
            }
        ),
        BelowFoldList = 0,
        BottomWidgets = 0
    }

    local createElement = React.createElement
    local var31 = VerticalList
    local tbl5 = {
        layoutOrder = tbl2.SecondaryList,
        integrationsGetter = getBelowFoldIntegrations,
        firstIntegrationToFocusCallback = 0,
        allowRightFocusEscape = 0
    }

    if not var30 or not FFlagSideSheetFocusNav or var16 then
        var21 = nil
    end

    tbl5.firstIntegrationToFocusCallback = var21

    tbl5.allowRightFocusEscape = var10
    tbl4.BelowFoldList = createElement(var31, tbl5)

    tbl4.BottomWidgets = if var1 then React.createElement(SideSheetWidgetList, {
        integrationsGetter = getScrollableContentBottomWidgetIntegrations,
        layoutOrder = tbl2.BottomWidgets,
        placement = Chrome.Enums.SideSheetPlacement.ScrollableContentBottom
    }) else nil

    local createElement2 = React.createElement
    local var32 = View
    local tbl6 = { tag = "col size-full" }

    local tbl7 = { ScrollableContent = 0, Footer = 0 }
    local createElement3 = React.createElement
    local var33 = ScrollView
    local tbl8 = {
        tag = {
            ["fill size-full-0"] = true,
            ["padding-x-xlarge"] = not FFlagSideSheetFullWidthScrollView
        },
        scroll = {
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(0, 0)
        },
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder
        },
        LayoutOrder = 1,
        selection = FFlagSideSheetFocusNav and { Selectable = false } or nil,
        scrollingFrameRef = 0
    }

    if not (FFlagSideSheetFocusNav and FFlagUseAnimateScrollViewToSelectionHelper) then
        var29 = nil
    end

    tbl8.scrollingFrameRef = var29
    tbl7.ScrollableContent = createElement3(var33, tbl8, tbl4)

    tbl7.Footer = React.createElement(Footer, { layoutOrder = 2 })
    local element2_2 = createElement2(var32, tbl6, tbl7)

    if FFlagEnableWhatsNew then
        element2_2 = React.createElement(WhatsNewAnchor, { anchorId = "sideSheet", tag = "size-full" }, { SideSheetPanel = element2_2 })
    end

    local createElement4 = React.createElement
    local var34 = DrawerContainer
    local tbl9 = {
        displayOrder = Constants.SideSheetDisplayOrder,
        menuWidth = menuWidth,
        leftOffset = left,
        topOffset = top,
        bottomOffset = bottom,
        backgroundStyle = backgroundStyle,
        onDrawerClosedAnalytics = onDrawerClosedAnalytics,
        allowOutsideInteraction = if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then var14 else nil,
        scrimIsModal = not ((FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu) and var14)
    }
    local tableValue1 = React.createElement("StyleLink", { StyleSheet = styleSheet })

    if FFlagSideSheetFocusNav then
        element2_2 = React.createElement(FocusRoot, {
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            isIsolated = true,
            frameProps = var10 and {
                SelectionBehaviorRight = Enum.SelectionBehavior.Escape
            } or nil
        }, { Content = element2_2 })
    end

    return createElement4(var34, tbl9, { FoundationStyleLink = tableValue1, element2_2 })
end

function module.createSideSheet(arg1, tbl3, arg2)
    if not root then
        local inExperienceSideSheet = Instance.new("Folder")
        inExperienceSideSheet.Name = "InExperienceSideSheet"
        inExperienceSideSheet.Parent = CoreGui

        local var2 = wrapWithProviders({ SideSheetContent = React.createElement(SideSheetContent, tbl3) }, arg1, arg2)

        root = ReactRoblox.createRoot(inExperienceSideSheet)
        root:render(var2)
    end

    return root
end

return module
