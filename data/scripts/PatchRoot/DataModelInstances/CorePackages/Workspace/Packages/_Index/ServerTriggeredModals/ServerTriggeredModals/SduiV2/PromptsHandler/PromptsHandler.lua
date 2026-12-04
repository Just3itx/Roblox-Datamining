-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:31:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local ServerTriggeredModalsParent = ServerTriggeredModals.Parent

local React = require(ServerTriggeredModalsParent.React)
local AppNavBar = require(ServerTriggeredModalsParent.AppNavBar)
local Foundation = require(ServerTriggeredModalsParent.Foundation)
local CentralOverlay = require(ServerTriggeredModalsParent.CentralOverlay)
local RobloxAppEnums = require(ServerTriggeredModalsParent.RobloxAppEnums)
local LocalUserIdStore = require(ServerTriggeredModalsParent.LocalUserIdStore).LocalUserIdStore
local SignalsReact = require(ServerTriggeredModalsParent.SignalsReact)
local SduiSharedUtilities = require(ServerTriggeredModalsParent.SduiSharedUtilities)
local SharedFlags = require(ServerTriggeredModalsParent.SharedFlags)

local FFlagPushNotificationsUpsellPassClientAttributesToPrompts = SharedFlags.FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local useDispatch = require(ServerTriggeredModalsParent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(ServerTriggeredModalsParent.RoactUtils).Hooks.RoactRodux.useStore

local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local View = Foundation.View

local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local logPromptModalSkipped = require(ServerTriggeredModals.logPromptModalSkipped)
local sendModalImpressionEvent = require(ServerTriggeredModalsParent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local fetchPrompts = require(ServerTriggeredModals.SduiV2.fetchPrompts)
local PromptsEntryPoint = require(ServerTriggeredModals.SduiV2.PromptsEntryPoint)
local PromptStyle = require(ServerTriggeredModals.SduiV2.PromptStyle)
local usePromptEntries = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPromptsModalSkipTelemetry = require(ServerTriggeredModals.Flags.FFlagPromptsModalSkipTelemetry)
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPrompt = if FFlagPlusUpsellSheetHomePrompt then require(script.Parent.Parent.PlusUpsellSheetPrompt) else nil
local getEntryPointSurfaceConfig = require(script.Parent.getEntryPointSurfaceConfig)
local getHomepagePromptsClientAttributes = require(script.Parent.Parent.getHomepagePromptsClientAttributes)
local CoachmarkRenderer = require(script.Parent.CoachmarkRenderer)
local SurfaceBanner = require(script.Parent.SurfaceBanner)

local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagPromptsHandlerCoachmarkEnabled = SharedFlags.FFlagPromptsHandlerCoachmarkEnabled
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagSduiSystemBannerComponent = SharedFlags.FFlagSduiSystemBannerComponent
local FFlagSduiSurfaceBannerScrollAwaySticky = SharedFlags.FFlagSduiSurfaceBannerScrollAwaySticky
local FFlagSduiSurfaceBannerAlwaysMounted = SharedFlags.FFlagSduiSurfaceBannerAlwaysMounted
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagSduiDismissPromptAction = SharedFlags.FFlagSduiDismissPromptAction
local FFlagHomepagePromptsPaddingFix = SharedFlags.FFlagHomepagePromptsPaddingFix
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch
local FFlagPromptsHandlerFetchOncePerSession = SharedFlags.FFlagPromptsHandlerFetchOncePerSession
local FIntPromptsHandlerSessionTimeoutMs = SharedFlags.FIntPromptsHandlerSessionTimeoutMs
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled

local tbl1 = ({})

local tbl2 = ({})

local function parsePromptStyles(fStringHomePromptsHandlerPromptStyles: string): {[any]: any}?
    local tbl3 = {}
    for value in string.gmatch(fStringHomePromptsHandlerPromptStyles, "[^,%s]+") do
        table.insert(tbl3, value)
    end
    return if #tbl3 == 0 then nil else tbl3
end

local function claimAppSessionRequest(chatLandingOpen, configKey: string): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    if not FFlagChatPushUpsellPromptsEnabled or chatLandingOpen ~= PromptsEntryPoint.ChatLandingOpen then
        return true
    end
    local currentUserId = LocalUserIdStore.getCurrentUserId(false)
    if tbl2[configKey] == currentUserId then
        return false
    end
    tbl2[configKey] = currentUserId
    return true
end

local function forwardsClientAttributes(chatLandingOpen) -- Luacid: Inlined by compiler; 1 call site recovered
    return if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then true else FFlagChatPushUpsellPromptsEnabled and chatLandingOpen == PromptsEntryPoint.ChatLandingOpen
end

local function getHomepagePromptStyles(homepageLaunch) -- Luacid: Inlined by compiler; 1 call site recovered
    if homepageLaunch ~= PromptsEntryPoint.HomepageLaunch then
        return nil
    end
    return (parsePromptStyles(SharedFlags.FStringHomePromptsHandlerPromptStyles))
end

local var1 = React.memo(function(tbl3) -- name: PromptsHandler
    local entryPoint = tbl3.entryPoint

    local var1 = FFlagNotificationStreamPromptsHandlerEnabled and entryPoint == PromptsEntryPoint.NotificationStreamOpen
    local promptStyle = tbl3.promptStyle

    local fFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagHomePromptsHandlerRestrictPromptStyles and SharedFlags.FFlagLuaAppEnableSduiHomePage
    local var2 = useDispatch()
    local var3 = if FFlagSduiDismissPromptAction then useStore() else nil
    local modalSignalStore = useModalSignalStore()
    local universeId = if (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) and tbl3.clientAttributes ~= nil then tbl3.clientAttributes.universeId else nil
    local replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then tbl3.replaceOnFetch else nil
    local var5 = if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then getHomepagePromptsClientAttributes.use(entryPoint, tbl3.clientAttributes) else nil

    local surfaceConfig = React.useMemo(function()
        if FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled then
            return getEntryPointSurfaceConfig(entryPoint, universeId)
        end
        return getEntryPointSurfaceConfig(entryPoint)
    end, FFlagEdpGameLeavePromptsHandlerEnabled and { entryPoint, universeId }
        or FFlagEdpOpenPromptsHandlerEnabled and { entryPoint, universeId }
        or { entryPoint })

    local var7 = SignalsReact.useSignalState(modalSignalStore.getHasShownGetter(entryPoint))
    local var8 = SignalsReact.useSignalState(modalSignalStore.getMetadataGetter(entryPoint))

    local clientAttributes = React.useMemo(function()
        if var1 then
            return tbl3.clientAttributes
        elseif FFlagPushNotificationsUpsellPassClientAttributesToPrompts
            and entryPoint == PromptsEntryPoint.HomepageLaunch
            and (not (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) or tbl3.clientAttributes == nil)
        then
            return var5
        elseif forwardsClientAttributes(entryPoint) and tbl3.clientAttributes ~= nil then
            return tbl3.clientAttributes
        elseif entryPoint == PromptsEntryPoint.HomepageLaunch then
            return getHomepagePromptsClientAttributes.get()
        end
        return nil
    end, {
        entryPoint,
        var5,
        tbl3.clientAttributes,
        var1
    })

    local useMemo = React.useMemo
    local function func1()
        return {
            entryPoint = entryPoint,
            surfaceKey = surfaceConfig.surfaceKey,
            configKey = surfaceConfig.configKey,
            clearOnEmptyResponse = true,
            allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
            loadTimer = SduiLoadTimer.createLoadTimer(surfaceConfig.configKey),
            clientAttributes = clientAttributes,
            replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then replaceOnFetch else nil,
            promptStyles = if fFlagLuaAppEnableSduiHomePage then getHomepagePromptStyles(entryPoint) else nil
        }
    end

    local var10 = if FFlagPromptsEdpOpenReplaceOnFetch then replaceOnFetch else nil
    local var11 = useMemo(func1, { entryPoint, surfaceConfig, clientAttributes, fFlagLuaAppEnableSduiHomePage, var10 })

    local var12 = React.useRef(os.clock() + FIntPromptsHandlerSessionTimeoutMs / 1000)

    if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
        React.useEffect(function()
            local bool1 = entryPoint == PromptsEntryPoint.HomepageLaunch
                and not ((FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) and tbl3.clientAttributes ~= nil)
            local sessionClientAttribute = if bool1 then getHomepagePromptsClientAttributes.sessionClientAttribute else nil

            if bool1 and clientAttributes == nil and (not FFlagPromptsHandlerFetchOncePerSession or sessionClientAttribute == nil) then
                return
            end

            if not FFlagPromptsHandlerFetchOncePerSession or sessionClientAttribute == nil then
                if claimAppSessionRequest(entryPoint, var11.configKey) then
                    local bool2 = if FFlagEdpOpenPromptsHandlerEnabled then bool1 or entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen else nil

                    if var1 or not FFlagEdpOpenPromptsHandlerEnabled and bool1 or FFlagEdpOpenPromptsHandlerEnabled and bool2 then
                        fetchPrompts(var11, true)
                        return
                    end
                    fetchPrompts(var11)
                end

                return
            end

            local configKey = var11.configKey
            local var13 = if clientAttributes then clientAttributes[sessionClientAttribute] else nil

            if var13 ~= nil then
                if tbl1[configKey] == false then
                    tbl1[configKey] = var13
                elseif tbl1[configKey] ~= var13 then
                    tbl1[configKey] = var13
                    fetchPrompts(var11, true)
                end

                return
            end

            if tbl1[configKey] ~= nil then
                return
            end

            local var14 = task.delay(math.max(0, var12.current - os.clock()), function()
                if tbl1[configKey] == nil then
                    tbl1[configKey] = false
                    fetchPrompts(var11, true)
                end
            end)
            return function()
                task.cancel(var14)
            end
        end, {
            entryPoint,
            var11,
            tbl3.clientAttributes,
            clientAttributes,
            var1
        })
    else
        local useEffect = React.useEffect
        local function func2()
            if not claimAppSessionRequest(entryPoint, var11.configKey) then
                return
            end

            local bool1 = if FFlagEdpOpenPromptsHandlerEnabled then entryPoint == PromptsEntryPoint.ExperienceDetailsPageOpen else nil

            if var1 or FFlagEdpOpenPromptsHandlerEnabled and bool1 then
                fetchPrompts(var11, true)
                return
            end
            fetchPrompts(var11)
        end

        local var13 = if FFlagEdpOpenPromptsHandlerEnabled then entryPoint elseif FFlagChatPushUpsellPromptsEnabled then entryPoint else nil
        useEffect(func2, { var11, var13, var1 })
    end

    local var13 = usePromptEntries(surfaceConfig.configKey, PromptStyle.Modal)
    local var14 = var13[1]
    local var15 = if FFlagSduiDismissPromptAction then React.useRef(nil) else nil
    local var16 = if FFlagSduiDismissPromptAction then React.useRef(nil) else nil
    local useEffect = React.useEffect
    local function func2()
        if var7 then
            if FFlagPromptsModalSkipTelemetry then
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.AlreadyShown, entryPoint, var13)
            end

            return
        end

        if var8 then
            if FFlagPromptsModalSkipTelemetry then
                logPromptModalSkipped.logAll(logPromptModalSkipped.Reason.LegacyMetadata, entryPoint, var13)
            end

            return
        end

        if var14 == nil
            or var14.config == nil
            or var14.identifier == nil
            or var14.robloxComponentType == nil
            or var14.title == nil
        then
            if FFlagPromptsModalSkipTelemetry and var14 ~= nil then
                logPromptModalSkipped.log(logPromptModalSkipped.Reason.IncompleteEntry, entryPoint, var14)
            end

            return
        end

        modalSignalStore.setHasShown(entryPoint, true)
        if FFlagPromptsModalSkipTelemetry then
            logPromptModalSkipped.markShown(entryPoint, var14)
        end
        var2(
            SetCentralOverlay(CentralOverlayType.SduiPromptModal, {
                configKey = surfaceConfig.configKey,
                appPage = surfaceConfig.appPage,
                modalId = var14.identifier,
                modalType = if FFlagPromptsImpressionUsesTitle then var14.title else var14.robloxComponentType
            })
        )

        if FFlagSduiDismissPromptAction then
            var15.current = var14.title
            var16.current = var14.identifier
        end
    end

    local var17 = if FFlagPromptsModalSkipTelemetry then var13 else nil
    useEffect(func2, { var7, var8, var2, modalSignalStore, var14, surfaceConfig, entryPoint, var17 })

    if FFlagSduiDismissPromptAction then
        React.useEffect(function()
            local current = var15.current
            if current == nil then
                return
            end
            for _, value in var13 do
                if value.title == current then
                    return
                end
            end

            local current2 = var16.current
            var15.current = nil
            var16.current = nil
            local centralOverlay = var3:getState().CentralOverlay
            if centralOverlay ~= nil
                and centralOverlay.OverlayType == CentralOverlayType.SduiPromptModal
                and centralOverlay.Arguments ~= nil
                and centralOverlay.Arguments.modalId == current2
            then
                var2(SetCentralOverlay())
            end
        end, { var13, var2, var3 })
    end

    if FFlagPlusUpsellSheetHomePrompt then
        PlusUpsellSheetPrompt.usePlusUpsellSheetPrompt(
            {
                entryPoint = entryPoint,
                hasShownKey = entryPoint,
                modalSignalStore = modalSignalStore
            }
        )
    end

    local bool1 = promptStyle == PromptStyle.SurfaceBanner
    local var18 = usePromptEntries(surfaceConfig.configKey, PromptStyle.SurfaceBanner)
    local var19 = if bool1 then var18[1] else nil
    local identifier = if var19 then var19.identifier or nil else nil
    local var20 = if var19 then if FFlagPromptsImpressionUsesTitle then var19.title else var19.robloxComponentType else nil
    local bool2 = promptStyle == PromptStyle.InlineBanner
    local var21 = usePromptEntries(surfaceConfig.configKey, PromptStyle.InlineBanner)
    local var22 = if bool2 then var21[1] else nil
    local identifier2 = if var22 then var22.identifier or nil else nil
    local var23 = if var22 then if FFlagPromptsImpressionUsesTitle then var22.title else var22.robloxComponentType else nil

    React.useEffect(function()
        if identifier and var20 then
            reportPromptImpression(var20, identifier):catch(function()
                Logger:warning("Failed to report prompt impression")
            end)
            sendModalImpressionEvent(identifier, var20)
        end
    end, { identifier, var20 })

    React.useEffect(function()
        if identifier2 and var23 then
            reportPromptImpression(var23, identifier2):catch(function()
                Logger:warning("Failed to report prompt impression")
            end)
            sendModalImpressionEvent(identifier2, var23)
        end
    end, { identifier2, var23 })

    local bool3 = false
    if FFlagPromptsHandlerCoachmarkEnabled then
        for _, value in (usePromptEntries(surfaceConfig.configKey, PromptStyle.Coachmark)) do
            if value.config and value.identifier and value.title then
                bool3 = true
                break
            end
        end
    end

    local scrollAwayEnabled = FFlagSduiSurfaceBannerScrollAwaySticky and FFlagAppIaScrollAway and AppNavBar.getScrollAwayEnabled()

    local var24 = var19 ~= nil or FFlagSduiSurfaceBannerAlwaysMounted
    local var25 = nil
    if bool1 then
        if FFlagSduiSystemBannerComponent and var24 and scrollAwayEnabled then
            var25 = React.createElement(SurfaceBanner, {
                identifier = if var19 then var19.identifier else nil,
                configKey = surfaceConfig.configKey,
                appPage = surfaceConfig.appPage,
                surfaceBannerContent = tbl3.surfaceBannerContent
            })
        elseif FFlagSduiSystemBannerComponent and var24 then
            local createElement = React.createElement
            local str1 = "Frame"
            local tbl4 = {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1
            }
            local tbl5 = {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }
                ),
                SurfaceBanner = 0,
                ContentContainer = 0
            }
            local var26

            if var19 then
                local createElement2 = React.createElement
                local var27 = SduiFeatureEntryPoint
                local tbl6 = {
                    configKey = surfaceConfig.configKey,
                    identifier = var19.identifier,
                    appPage = surfaceConfig.appPage,
                    additionalAnalyticsData = if FFlagPromptsActionEventLogging then {
                        promptInstanceId = if var19.identifier then var19.identifier else nil
                    } else nil,
                    shouldDisplayLoading = false,
                    shouldDisplayError = false,
                    LayoutOrder = 1
                }
                var26 = createElement2(var27, tbl6)
            else
                var26 = nil
            end

            tbl5.SurfaceBanner = var26

            tbl5.ContentContainer = React.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundTransparency = 1
                },
                {
                    UIFlexItem = React.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
                    Content = tbl3.surfaceBannerContent
                }
            )
            var25 = createElement(str1, tbl4, tbl5)
        else
            var25 = tbl3.surfaceBannerContent
        end
    elseif bool2 then
        if var22 then
            local createElement = React.createElement
            local var26 = SduiFeatureEntryPoint
            local tbl4 = {
                configKey = surfaceConfig.configKey,
                identifier = var22.identifier,
                appPage = surfaceConfig.appPage,
                additionalAnalyticsData = if FFlagPromptsActionEventLogging then {
                    promptInstanceId = if var22.identifier then var22.identifier else nil
                } else nil,
                shouldDisplayLoading = false,
                shouldDisplayError = false
            }
            var25 = createElement(var26, tbl4)
        else
            var25 = tbl3.inlineBannerFallback
        end
    end

    if (FFlagHomepagePromptsPaddingFix or var1) and bool2 then
        local bool4 = var18[1] ~= nil
        if var25 ~= nil then
            local bool5 = bool4 and tbl3.topPadding ~= nil
            local bool6 = tbl3.bottomPadding ~= nil
            var25 = React.createElement(View, {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                padding = {
                    top = if bool5 then UDim.new(0, tbl3.topPadding) else nil,
                    bottom = if bool6 then UDim.new(0, tbl3.bottomPadding) else nil
                }
            }, { InlineBanner = var25 })
        elseif bool4 and tbl3.topPadding then
            var25 = React.createElement("Frame", { Size = UDim2.new(1, 0, 0, tbl3.topPadding), BackgroundTransparency = 1 })
        end
    end

    if not (FFlagPromptsHandlerCoachmarkEnabled and bool3) then
        return var25
    end

    return React.createElement(React.Fragment, nil, {
        Slot = var25,
        Coachmarks = React.createElement(CoachmarkRenderer, { surfaceConfig = surfaceConfig, hasShownKey = entryPoint })
    })
end)

function var1.resetFetchedSessionsForTests()
    table.clear(tbl1)
    table.clear(tbl2)
end
return var1
