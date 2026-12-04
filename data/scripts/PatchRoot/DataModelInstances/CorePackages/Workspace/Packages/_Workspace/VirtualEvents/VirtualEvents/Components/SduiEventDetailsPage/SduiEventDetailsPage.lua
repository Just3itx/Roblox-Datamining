-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:11:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local VirtualEventsParent = VirtualEvents.Parent

local IXPService = game:GetService("IXPService")
local fireEventDetailsPageVisit = require(VirtualEvents.Analytics.fireEventDetailsPageVisit)
local fetchEventDetailsPage = require(script.Parent.fetchEventDetailsPage)
local getEventDetailsPageKey = require(script.Parent.getEventDetailsPageKey)
local EventDetailsFeedSkeleton = require(script.Parent.EventDetailsFeedSkeleton)
local EventDetailsFullBleedSkeleton = require(script.Parent.EventDetailsFullBleedSkeleton)
local EventDetailsActionBarSkeleton = require(script.Parent.EventDetailsActionBarSkeleton)
local _Navigation = require(VirtualEventsParent.Navigation)
local Foundation = require(VirtualEventsParent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local React = require(VirtualEventsParent.React)
local useNavigation = require(VirtualEventsParent.Navigation).useNavigation
local useRouteName = require(VirtualEventsParent.Navigation).useRouteName
local useNavigationFocus = require(VirtualEventsParent.Navigation).useNavigationFocus
local useDeviceType = require(VirtualEventsParent.RobloxAppHooks).useDeviceType
local SduiSharedUtilities = require(VirtualEventsParent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local RobloxAppEnums = require(VirtualEventsParent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DeviceType = RobloxAppEnums.DeviceType
local FFlagLuaAppSduiEventDetailsLogExposure = require(VirtualEventsParent.SharedFlags).FFlagLuaAppSduiEventDetailsLogExposure
local FFlagLuaAppSduiEventDetailsCenterSheet = require(VirtualEventsParent.SharedFlags).FFlagLuaAppSduiEventDetailsCenterSheet

local FFlagLuaAppSduiEventDetailsActionBarInFeed = require(VirtualEventsParent.SharedFlags).FFlagLuaAppSduiEventDetailsActionBarInFeed
local FStringLuaAppSduiEventDetailsIxpLayer = require(VirtualEventsParent.SharedFlags).FStringLuaAppSduiEventDetailsIxpLayer
local FFlagSduiPageEntryUseSharedHooks = require(VirtualEventsParent.SharedFlags).FFlagSduiPageEntryUseSharedHooks

local FFlagLuaAppSduiEventDetailsSheetFocusNavigation = require(VirtualEventsParent.SharedFlags).FFlagLuaAppSduiEventDetailsSheetFocusNavigation

local function getFromPropsOrNavigationParams(tbl1, str1: string) -- Luacid: Inlined by compiler; 4 call sites recovered
    local param = tbl1.navigation and tbl1.navigation.getParam("extraProps")
    return tbl1[str1] or param and param[str1]
end

local function _(str1: string, str2: string): string -- Luacid: unused: defined but never referenced
    return str1 .. "_" .. str2
end

return React.memo(function(tbl1) -- name: SduiEventDetailsPage
    local var1 = useTokens()
    local virtualEventId = getFromPropsOrNavigationParams(tbl1, "eventId") or tbl1.navigation and tbl1.navigation.getParam("detail")
    local fromPropsOrNavigationParams = getFromPropsOrNavigationParams(tbl1, "universeId")
    local channel = getFromPropsOrNavigationParams(tbl1, "referralSource")
    local configKey = getEventDetailsPageKey(virtualEventId)

    local pageTimer = React.useMemo(function()
        return getFromPropsOrNavigationParams(tbl1, "pageTimer") or SduiLoadTimer.createLoadTimer(AppPage.EventDetails)
    end, {})

    local var4 = useNavigation()
    local var5 = useRouteName()
    local var6 = useNavigationFocus()
    local bool1

    if FFlagLuaAppSduiEventDetailsCenterSheet then
        local var7 = useDeviceType()
        bool1 = var7 == DeviceType.Desktop or var7 == DeviceType.Tablet
    else
        bool1 = nil
    end

    local var7 = React.useCallback(function()
        if var5 == AppPage.EventDetails and var6 then
            var4.goBack()
        end
    end, { var4, var5, var6 })

    local var8, var9, var10, var11

    if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
        local var12
        var8, var12 = React.useState(false)

        var9 = React.useCallback(function()
            var12(true)
        end, {})

        React.useEffect(function()
            if not var6 then
                var12(false)
            end
        end, { var6 })
        var10 = React.useCallback(function()
            var12(false)
            var7()
        end, { var7 })
        local var13 = require(script.Parent.useEventDetailsSheetFocusNavigation)(var9, var6)
        local var14 = React.useRef(nil)
        local var15 = React.useCallback(function(current)
            if current and var14.current and current ~= var14.current then
                var12(false)
            end
            if current then
                var14.current = current
            end
        end, {})
        var11 = require(VirtualEventsParent.ReactUtils).useComposedRef(var13, var15)
    else
        var10 = var7
        var8 = false
        var11 = nil
        var9 = nil
    end

    React.useEffect(function()
        if virtualEventId then
            fetchEventDetailsPage(virtualEventId, pageTimer)
        end
    end, { virtualEventId, pageTimer })

    React.useEffect(function()
        if virtualEventId and FFlagLuaAppSduiEventDetailsLogExposure then
            IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppSduiEventDetailsIxpLayer)
        end
    end, { virtualEventId })

    React.useEffect(function()
        if not virtualEventId then
            return
        end

        fireEventDetailsPageVisit({
            virtualEventId = virtualEventId,
            universeId = tostring(fromPropsOrNavigationParams or ""),
            channel = channel or "link"
        })
    end, { virtualEventId })

    local scrollingFrameRef = React.useRef(nil)

    if virtualEventId == nil then
        return nil
    end

    local createElement = React.createElement
    local root = Foundation.Sheet.Root
    local tbl2 = {
        isOpen = if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then var6 and not var8 else var6,
        snapPoints = { 1 },
        displaySize = Foundation.Enums.DialogSize.Large,
        preferCenterSheet = bool1,
        centerSheetHeight = if FFlagLuaAppSduiEventDetailsCenterSheet then 1 else nil,
        onClose = var10,
        ref = var11
    }
    local tbl3 = {
        FullBleed = React.createElement(Foundation.Sheet.FullBleed, {
            aspectRatio = 16 / 9
        }, {
            FullBleedContent = React.createElement(SduiFeatureEntryPoint, {
                appPage = AppPage.EventDetails,
                configKey = configKey,
                identifier = "event_details_sheet_full_bleed",
                loadingSlot = React.createElement(EventDetailsFullBleedSkeleton),
                shouldDisplayError = false,
                Size = UDim2.fromScale(1, 1),
                AutomaticSize = Enum.AutomaticSize.None
            })
        }),
        Content = 0,
        Actions = 0
    }

    local createElement2 = React.createElement
    local content = Foundation.Sheet.Content
    local tbl4 = { scrollingFrameRef = scrollingFrameRef }

    local createElement3 = React.createElement
    local var13 = SduiPageEntryPoint
    local tbl5 = {
        appPage = AppPage.EventDetails,
        configKey = configKey,
        identifier = if FFlagSduiPageEntryUseSharedHooks then "event_details_feed" else configKey .. "_event_details_feed",
        onCloseActivated = 0,
        pageTimer = 0,
        includeNavigationHeaderBar = false,
        backgroundStyle = 0,
        disableRootPadding = true,
        scrollingFrameRef = 0,
        snackbarPortalLayoutOrder = 2147483647,
        loadingSlot = 0
    }

    if not FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
        var9 = nil
    end

    tbl5.onCloseActivated = var9
    tbl5.pageTimer = pageTimer

    tbl5.backgroundStyle = var1.Color.None

    tbl5.scrollingFrameRef = scrollingFrameRef

    tbl5.loadingSlot = React.createElement(EventDetailsFeedSkeleton)
    tbl3.Content = createElement2(content, tbl4, createElement3(var13, tbl5))

    tbl3.Actions = if FFlagLuaAppSduiEventDetailsActionBarInFeed then nil else React.createElement(
        Foundation.Sheet.Actions,
        nil,
        React.createElement(SduiFeatureEntryPoint, {
            appPage = AppPage.EventDetails,
            configKey = configKey,
            identifier = "event_details_action_bar",
            loadingSlot = React.createElement(EventDetailsActionBarSkeleton),
            shouldDisplayError = false
        })
    )
    return createElement(root, tbl2, tbl3)
end)
