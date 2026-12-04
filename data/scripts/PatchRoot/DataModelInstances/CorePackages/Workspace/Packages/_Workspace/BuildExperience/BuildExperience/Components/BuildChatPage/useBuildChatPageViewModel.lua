-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:21Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local _ModelPickerTypes = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)

local GuiService = game:GetService("GuiService")
local MessageBusService = game:GetService("MessageBusService")
local UserInputService = game:GetService("UserInputService")

local CreatorAgentChat = require(BuildExperienceParent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(BuildExperienceParent.DataHydration.UniverseConfiguration)
local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)
local Signals = require(BuildExperienceParent.Signals)
local SignalsReact = require(BuildExperienceParent.SignalsReact)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)

local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildRequestPromptChipsOnEdit = require(BuildExperience.Flags.FFlagBuildRequestPromptChipsOnEdit)
local useBuildPromptChipRequests = require(BuildExperience.Chat.useBuildPromptChipRequests)
local useBuildPromptDraft = require(BuildExperience.Chat.useBuildPromptDraft)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local GetBuildPromptChipsStore = require(BuildExperience.Stores.GetBuildPromptChipsStore)
local GetBuildOverflowMenuStore = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local promptChipsStatus = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
local _BuildChatPageView = require(script.Parent.BuildChatPageView)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)

local FFlagBuildExperienceFTUXChipConversationIdTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipConversationIdTelemetry)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local useCreatorCreditChatUpsellViewModel = require(script.Parent.useCreatorCreditChatUpsellViewModel)
local FFlagBuildExperienceLibrary = require(BuildExperienceParent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceAnalytics = require(BuildExperienceParent.SharedFlags).FFlagBuildExperienceAnalytics
local FFlagBuildAdsFundedNotCreatedError = require(BuildExperienceParent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local useAgentAdCampaignChatViewModel = if FFlagBuildAgentAdCampaignCard then require(script.Parent.useAgentAdCampaignChatViewModel) else nil
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local GetAdUpsellEventStore = if FFlagBuildAdUpsell then require(BuildExperience.Stores.GetAdUpsellEventStore) else nil
local GameConfigurationLabels = if FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion then require(BuildExperience.utils.GameConfigurationLabels) else nil
local useAdUpsellChatViewModel = if FFlagBuildAdUpsell then require(script.Parent.useAdUpsellChatViewModel) else nil
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildEventsUpdate1 = require(BuildExperience.Flags.FFlagBuildEventsUpdate1)

local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local engineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage = if engineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local default = require(BuildExperienceParent.LinkingProtocol).LinkingProtocol.default
local PermissionsProtocol = require(BuildExperienceParent.PermissionsProtocol).PermissionsProtocol
local useTokens = Foundation.Hooks.useTokens

local messageId = MessageBusService:GetMessageId("Realtime", "appResume")

local tbl1 = {
    groups = {},
    allComplete = false
}

local tbl2 = {
    "1 of 4: What type of game do you want to create",
    "2 of 4: Pick a style",
    "3 of 4: Pick a location",
    "4 of 4: What do players do?",
    "Looks fun! Hit send"
}

local function neverGateSend(): boolean
    return false
end

local tbl3 = {
    adUpsellCards = {},
    adUpsellCongratsAnchorIndex = nil,
    adUpsellFreePromotionsRemaining = 0,
    isAdUpsellCreatePending = false,
    isAdCampaignSheetOpen = false,
    hasAdCampaignCreateError = false,
    adCampaignCreateErrorKind = nil,
    adCampaignAttemptedOption = nil,
    adCampaignDurationDays = nil,
    adCampaignEstimatedPriceRobux = nil,
    adCampaignOffers = nil,
    adCampaignRunStartTimeMs = nil,
    adCampaignRunEndTimeMs = nil,
    isAdCampaignCreatedToastVisible = false,
    onAdCampaignCreatedToastDismiss = function() end,
    onAdUpsellCreate = function() end,
    onAdUpsellDismiss = function() end,
    onAdUpsellImpression = function() end,
    onAdCampaignSheetClose = function() end,
    onAdCampaignSheetCreate = function() end
}

local tbl4 = {
    isSheetOpen = false,
    isCreatePending = false,
    hasCreateError = false,
    createErrorKind = nil,
    campaignOffers = nil,
    runStartTimeMs = nil,
    onOfferSelected = function() end,
    isCreateDisabled = function(): boolean
        return true
    end,
    getCardState = function()
        return nil
    end,
    onSheetClose = function() end,
    onSheetCreate = function() end
}

local function getKeyboardTop(): number -- Luacid: Inlined by compiler; 2 call sites recovered
    if not UserInputService.OnScreenKeyboardVisible then
        return 0
    end
    local vector2 = GuiService:GetGuiInset()
    return math.max(0, UserInputService.OnScreenKeyboardPosition.Y - vector2.Y)
end

local function useUniverseSummary(universeId: number?)
    local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()
    local var1 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            if universeId == nil or universeId == 0 then
                return nil
            end
            return universeConfigurationStore.getAndFetchSummary(universeId).data(arg1)
        end)
    end, { universeConfigurationStore, universeId })

    return SignalsReact.useSignalState(var1)
end

local function fetchCachedUniverseSummary(universeId: number) -- Luacid: Inlined by compiler; 2 call sites recovered
    local universeConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore()
    if universeConfigurationStore.getSummary(universeId).data(false) ~= nil then
        universeConfigurationStore.fetchSummary(universeId)
    end
end

local function getResolvedSessionId(messages, sessionId: string?, universeId: number?)
    if sessionId ~= nil and sessionId ~= "" then
        return sessionId
    end
    for i = #messages, 1, -1 do
        local var1 = messages[i]

        if var1.kind == "assistant_turn" and var1.sessionId ~= nil and (universeId == nil or var1.universeId == universeId) then
            return var1.sessionId
        end
    end
    return nil
end

local function getHydratedExperienceName(experienceName: string, arg1): string -- Luacid: Inlined by compiler; 1 call site recovered
    local name = if arg1 == nil then nil else arg1.name
    return if typeof(name) == "string" and name ~= "" then name else experienceName
end

local function hasUserMessage(messages) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, value in messages do
        if value.kind == "user_message" then
            return true
        end
    end
    return false
end

local function usePromptChipViewModel(arg1, target, bool1: boolean)
    local tbl5 = {}
    local bool2 = false
    local function func1() end
    local onChipExhausted = nil
    local setComposerText = arg1.setComposerText
    local setPrefilledComposerText = arg1.setPrefilledComposerText
    local var1 = nil
    local bool3 = false
    local func2 = neverGateSend

    if not (FFlagBuildEnableFTUXChips or FFlagBuildRequestPromptChipsOnEdit) then
        return {
            promptChips = tbl5,
            isPromptChipsLoading = bool2,
            onPromptChipActivated = func1,
            onPromptChipExhausted = onChipExhausted,
            onComposerChanged = setComposerText,
            onPrefilledComposerText = setPrefilledComposerText,
            guidanceText = var1,
            isSendGated = bool3,
            isSendGatedNow = func2
        }
    end

    local buildPromptChipsStore = GetBuildPromptChipsStore()
    local var2 = FFlagBuildEnableFTUXChips
        and not bool1
        and arg1.isHistoryHydrationComplete
        and not arg1.isHistoryLoading
        and #arg1.messages == 0
    local sessionKey = `{target.universeId or 0}:{target.placeId or 0}:{target.sessionId or "new"}`
    local conversationId = if FFlagBuildExperienceFTUXChipConversationIdTelemetry then arg1.currentSessionId else target.sessionId

    local telemetryGranularity = React.useMemo(function()
        return {
            universeId = target.universeId,
            placeId = target.placeId,
            conversationId = conversationId
        }
    end, { target.universeId or 0, target.placeId or 0, conversationId or "" })

    local var5 = useBuildPromptChipRequests(buildPromptChipsStore, {
        isActive = var2,
        sessionKey = sessionKey,
        shouldRequestInitialChips = var2,
        telemetryGranularity = telemetryGranularity
    })
    local var6 = React.useRef(nil)
    local num1 = 0
    local function func3(_: number) end
    local bool4 = false
    local function func4(_: boolean) end
    local tbl6 = { current = false }
    local tbl7 = { current = 0 }
    local tbl8 = { current = false }
    local tbl9 = { current = 0 }
    local tbl10 = { current = 0 }
    if FFlagBuildExperienceFTUXChipSendGuidance then
        local var7
        num1, var7 = React.useState(0)
        func3 = var7
        local var8
        bool4, var8 = React.useState(false)
        func4 = var8
        tbl6 = React.useRef(false)
        tbl7 = React.useRef(0)
        tbl8 = React.useRef(false)
        tbl9 = React.useRef(0)
        tbl10 = React.useRef(0)
        React.useEffect(function()
            tbl7.current = 0
            tbl9.current = 0
            tbl10.current = 0
            func3(0)
            func4(false)
            tbl6.current = false
            var6.current = nil
        end, { sessionKey })
        setPrefilledComposerText = React.useCallback(function(str2: string)
            if str2 ~= "" then
                tbl6.current = true
                func4(true)
            end
            arg1.setPrefilledComposerText(str2)
        end, { arg1.setPrefilledComposerText })
    end

    if FFlagBuildEnableFTUXChips then
        local var7 = SignalsReact.useSignalState(buildPromptChipsStore.getChips)
        local var8 = SignalsReact.useSignalState(buildPromptChipsStore.getStatus)
        tbl5 = not var2 and {} or var7
        bool2 = var2 and var8 == promptChipsStatus.PROMPT_CHIPS_STATUS.Loading
        func1 = React.useCallback(function(arg2)
            local value = arg1.composerText:getValue()
            if FFlagBuildExperienceFTUXChipSendGuidance then
                local var9 = tbl9
                var9.current += 1
            end
            local current = tbl9.current
            local current2 = tbl10.current
            var5.requestChipsForSelection(value, arg2, function(current3)
                if FFlagBuildExperienceFTUXChipSendGuidance and current ~= tbl9.current or arg1.composerText:getValue() ~= value then
                    return
                end
                var6.current = current3
                arg1.setComposerText(current3)

                if FFlagBuildExperienceFTUXChipSendGuidance and current2 == tbl10.current and var2 and current3 ~= value then
                    local var9 = tbl7
                    var9.current = math.min(tbl7.current + 1, 4)
                    func3(tbl7.current)
                end
            end)
        end, {
            arg1.composerText,
            arg1.setComposerText,
            var5,
            var6,
            tbl9,
            tbl10,
            var2
        })

        if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
            onChipExhausted = var5.onChipExhausted
        end
    end

    if FFlagBuildExperienceFTUXChipSendGuidance
        and var2
        and #arg1.composerImages == 0
        and #arg1.composerResourceAttachments == 0
        and (#tbl5 > 0 or bool2)
    then
        local bool5 = num1 == 0 and arg1.composerText:getValue() ~= ""

        if bool4 or bool5 then
            var1 = nil
        else
            var1 = tbl2[num1 + 1]
        end

        bool3 = not bool4 and not bool5 and num1 < 3
    end
    if FFlagBuildExperienceFTUXChipSendGuidance then
        tbl8.current = bool3

        func2 = React.useCallback(function()
            return tbl8.current and not tbl6.current and tbl7.current < 3
        end, {})
    end

    if FFlagBuildRequestPromptChipsOnEdit or FFlagBuildExperienceFTUXChipSendGuidance then
        setComposerText = React.useCallback(function(current: string)
            arg1.setComposerText(current)
            if var6.current == current then
                var6.current = nil
                return
            end
            var6.current = nil
            if FFlagBuildExperienceFTUXChipSendGuidance then
                local var7 = tbl10
                var7.current += 1
            end
            if FFlagBuildExperienceFTUXChipSendGuidance then
                tbl6.current = true
                func4(true)
            end
            if FFlagBuildRequestPromptChipsOnEdit then
                var5.requestChipsForEdit(current)
            end
        end, {
            arg1.setComposerText,
            var5,
            var6,
            var2
        })
    end

    return {
        promptChips = tbl5,
        isPromptChipsLoading = bool2,
        onPromptChipActivated = func1,
        onPromptChipExhausted = onChipExhausted,
        onComposerChanged = setComposerText,
        onPrefilledComposerText = setPrefilledComposerText,
        guidanceText = var1,
        isSendGated = bool3,
        isSendGatedNow = func2
    }
end

local function useChatOpen(target)
    local var1 = React.useRef(nil)
    if target.chatOpenId ~= nil then
        var1.current = target.chatOpenId
    end
    local current = var1.current

    if current ~= nil then
        CreatorAgentChat.chatOpenTelemetry.open(current, target.universeId)
        if target.universeId ~= nil then
            CreatorAgentChat.chatOpenTelemetry.setUniverseId(current, target.universeId)
        end
    end
    React.useEffect(function()
        if current == nil then
            return nil
        end
        local var2 = current
        return function()
            CreatorAgentChat.chatOpenTelemetry.close(var2)
        end
    end, { current })
    return current
end

local function useChatOpenSessionLink(chatOpenId: string?, target, currentSessionId: string?)
    local var1 = React.useRef(nil)
    local var2 = currentSessionId or target.sessionId

    if chatOpenId ~= nil then
        CreatorAgentChat.chatOpenTelemetry.setSessionId(chatOpenId, var2)
    end
    React.useEffect(function()
        if chatOpenId == nil or var2 == nil then
            return
        end
        local current = var1.current
        if current ~= nil and current.chatOpenId == chatOpenId and current.sessionId == var2 then
            return
        end

        var1.current = { chatOpenId = chatOpenId, sessionId = var2 }
        sendBuildExperienceEvent(
            "CHAT_SESSION_LINKED",
            {
                universeId = target.universeId,
                placeId = target.placeId,
                conversationId = var2,
                chatOpenId = chatOpenId
            }
        )
    end, { chatOpenId, var2 })
end

local function useAdCampaignCreatedToastView(universeId: number?, conversationId: string?, callback: ((...any) -> (...any))?)
    local var1 = React.useCallback(function()
        sendBuildExperienceEvent(
            "AD_CAMPAIGN_VIEW_CLICK",
            { universeId = universeId, conversationId = conversationId },
            { context = "success_toast" }
        )

        if callback ~= nil then
            callback()
        end
    end, { universeId, conversationId, callback })
    return if callback == nil then nil else var1
end

local function useChatPromptDraft(tbl5, arg1, tbl6)
    if FFlagBuildExperienceMonetizationNativeUI then
        local var1 = useBuildPromptDraft
        local universeId = tbl5.target.universeId
        local sessionId = tbl5.target.sessionId
        local onPrefilledComposerText = tbl6.onPrefilledComposerText
        local sendMessage = arg1.sendMessage
        local bool1 = tbl5.isFocused ~= false
        if not FFlagBuildExperienceDeveloperProductContext then
            arg1 = nil
        end

        var1(universeId, sessionId, onPrefilledComposerText, sendMessage, bool1, arg1)
        return
    end
    if not FFlagBuildExperienceManageDevProduct and not FFlagBuildInspirationTab then
        return
    end

    local var1 = useBuildPromptDraft
    local universeId = tbl5.target.universeId
    local sessionId = tbl5.target.sessionId
    local onPrefilledComposerText = tbl6.onPrefilledComposerText
    local sendMessage = arg1.sendMessage
    local var2 = nil
    if not FFlagBuildExperienceDeveloperProductContext then
        arg1 = nil
    end

    var1(universeId, sessionId, onPrefilledComposerText, sendMessage, var2, arg1)
end

local function useBuildChatPageViewModel(tbl5)
    local var1 = useTokens()
    local var2 = useUniverseSummary(tbl5.target.universeId)
    local buildOverflowMenuStore = GetBuildOverflowMenuStore()
    local creatorAgentResumeStore = GetCreatorAgentResumeStore()
    local selectedChipGroupName, var4 = React.useState(nil)
    local isChatScrollable, var6 = React.useState(false)

    local var7, var8 = React.useState(nil)
    local var9, var10 = React.useState(function()
        return engineFeature and BuildAppStorage.isPushNotificationsUpsellDismissedPermanently()
    end)
    local isPushNotificationsRequestPending, var12 = React.useState(false)
    local shouldOpenPushNotificationsSettings, var14 = React.useState(false)
    local var15, var16 = React.useState(function()
        return engineFeature and BuildAppStorage.wasPushNotificationsUpsellShownToday()
    end)

    local var17, var18 = React.useState(false)
    local var19 = React.useRef(false)

    local var20, var21 = React.useState((getKeyboardTop()))
    local var22, var23 = React.useState(0)

    local callback = React.useCallback(function()
        return PermissionsProtocol.default:hasPermissions({ PermissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(function(arg1)
            if not var19.current then
                return
            end

            var8(arg1.status)
            if arg1.status == PermissionsProtocol.Status.AUTHORIZED then
                var14(false)
            end
        end, function() end)
    end, {})

    React.useEffect(function()
        var19.current = true
        callback()

        local var24 = MessageBusService:Subscribe(messageId, callback, false, true)
        return function()
            var19.current = false
            var24:Disconnect()
        end
    end, { callback })

    local onNotifyMe = React.useCallback(function()
        if isPushNotificationsRequestPending then
            return
        end

        var12(true)
        PermissionsProtocol.default:requestPermissions({ PermissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(
            function(arg1)
                if not var19.current then
                    return
                end
                var8(arg1.status)
                if arg1.status == PermissionsProtocol.Status.DENIED then
                    var14(true)
                end
                var12(false)
            end,
            function()
                if var19.current then
                    var12(false)
                end
            end
        )
    end, { isPushNotificationsRequestPending })

    local onOpenPushNotificationsSettings = React.useCallback(function()
        default:switchToSettingsApp():catch(function() end)
    end, {})

    local onNotNow = React.useCallback(function()
        if engineFeature then
            BuildAppStorage.markPushNotificationsUpsellDismissedPermanently()
        end
        var10(true)
    end, {})

    local var27 = React.useCallback(function()
        var21((getKeyboardTop()))
    end, {})

    React.useEffect(function()
        var27()
        local connection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(var27)
        local connection2 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(var27)
        local connection3 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(var27)
        return function()
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, { var27 })

    local onPageMetricsChanged = React.useCallback(function(arg1)
        var23(arg1.AbsolutePosition.Y + arg1.AbsoluteSize.Y)
    end, {})

    local onChatViewportChanged = React.useCallback(function(arg1)
        local absoluteWindowSizeY = arg1.AbsoluteWindowSize.Y
        var6(absoluteWindowSizeY > 0 and absoluteWindowSizeY < arg1.AbsoluteCanvasSize.Y)
    end, {})

    local var30 = if var20 <= 0 or var22 <= 0 then 0 else math.max(0, var22 - var20)
    local bool1 = tbl5.target.isNewGameTarget == true
    local var31, var32, bool2, bool3, bool4, bool5

    if FFlagBuildCheckGamePermissions then
        var31, var32 = useGamePermissions({ universeId = tbl5.target.universeId, isNewGame = bool1 })

        bool2 = not var31.canEditOnBuild

        bool3 = not var31.canEdit
        bool4 = not var31.canEdit
        bool5 = not var31.canAdvertise
    else
        bool2 = false
        bool4 = false
        bool5 = false
        var32 = false
        var31 = nil
        bool3 = false
    end

    local chatOpenId = if FFlagBuildExperienceChatOpenId then useChatOpen(tbl5.target) else nil
    local useMemo = React.useMemo
    local function func1()
        return {
            universeId = tbl5.target.universeId,
            placeId = tbl5.target.placeId,
            sessionId = tbl5.target.sessionId,
            experienceName = getHydratedExperienceName(tbl5.target.experienceName, var2),
            isNewGameTarget = tbl5.target.isNewGameTarget,
            modelSelectionDraftId = if FFlagBuildExperienceModelPicker then tbl5.target.modelSelectionDraftId else nil,
            creatorName = tbl5.target.creatorName,
            gameIcon = tbl5.target.gameIcon,
            chatOpenId = if FFlagBuildExperienceChatOpenId then chatOpenId else nil
        }
    end

    local universeId = tbl5.target.universeId
    local placeId = tbl5.target.placeId
    local sessionId = tbl5.target.sessionId
    local experienceName = tbl5.target.experienceName
    local isNewGameTarget = tbl5.target.isNewGameTarget
    local modelSelectionDraftId = tbl5.target.modelSelectionDraftId
    local creatorName = tbl5.target.creatorName
    local gameIcon = tbl5.target.gameIcon
    local var33 = if FFlagBuildExperienceChatOpenId then chatOpenId else nil
    local target = useMemo(func1, {
        universeId,
        placeId,
        sessionId,
        experienceName,
        isNewGameTarget,
        modelSelectionDraftId,
        creatorName,
        gameIcon,
        var2,
        var33
    })

    local useCallback = React.useCallback
    local function func2(tbl6)
        if FFlagBuildExperienceModelPicker and target.modelSelectionDraftId ~= nil then
            GetBuildModelSelectionStore(false).promoteDraft(target.modelSelectionDraftId, tbl6.universeId)
        end

        if FFlagBuildExperienceChatOpenId and target.chatOpenId ~= nil then
            CreatorAgentChat.chatOpenTelemetry.setUniverseId(target.chatOpenId, tbl6.universeId)
        end
        if tbl5.onNavigateToResolvedTarget == nil then
            return
        end

        tbl5.onNavigateToResolvedTarget({
            universeId = tbl6.universeId,
            placeId = tbl6.placeId,
            sessionId = tbl6.sessionId,
            experienceName = target.experienceName,
            isNewGameTarget = target.isNewGameTarget,
            modelSelectionDraftId = if FFlagBuildExperienceModelPicker then target.modelSelectionDraftId else nil,
            creatorName = target.creatorName,
            gameIcon = target.gameIcon,
            chatOpenId = if FFlagBuildExperienceChatOpenId then target.chatOpenId else nil
        })
    end

    local tbl6 = if FFlagBuildExperienceModelPicker then { tbl5.onNavigateToResolvedTarget, target } else {
        tbl5.onNavigateToResolvedTarget,
        target.experienceName,
        target.isNewGameTarget,
        target.creatorName,
        target.gameIcon,
        if FFlagBuildExperienceChatOpenId then target.chatOpenId else nil
    }
    local onProjectResolved = useCallback(func2, tbl6)

    local var36, var37 = React.useState({ count = 0, reason = nil })

    local var38 = React.useCallback(function(outOfCredits: number?, reason)
        if outOfCredits ~= CreatorAgentChat.ErrorCodes.OutOfCredits then
            return
        end

        var37(function(arg1)
            return {
                count = arg1.count + 1,
                reason = reason
            }
        end)
    end, {})

    local adUpsellEventStore = if FFlagBuildAdUpsell then GetAdUpsellEventStore(false) else nil

    local onAssistantTurnCompleted = if FFlagBuildAdUpsell then React.useCallback(function(arg1)
        if adUpsellEventStore ~= nil then
            adUpsellEventStore.reportAssistantTurnCompleted(arg1)
        end
    end, { adUpsellEventStore }) else nil

    local var40 = useChatSessionCore
    local tbl7 = {
        universeId = tbl5.target.universeId,
        placeId = tbl5.target.placeId,
        sessionId = tbl5.target.sessionId,
        autoFocusComposer = bool1,
        createUniverseOnFirstPrompt = bool1,
        modelSelectionDraftId = if FFlagBuildExperienceModelPicker then target.modelSelectionDraftId else nil,
        onProjectResolved = onProjectResolved,
        onPromptFailure = 0,
        trackAdUpsellTurns = 0,
        onAssistantTurnCompleted = 0,
        sendMessageWhen = 0
    }

    if FFlagBuildExperienceModelPicker then
        var38 = nil
    end

    tbl7.onPromptFailure = var38
    tbl7.trackAdUpsellTurns = FFlagBuildAdUpsell
    tbl7.onAssistantTurnCompleted = onAssistantTurnCompleted
    tbl7.sendMessageWhen = not bool2
    local var41 = var40(tbl7)

    if FFlagBuildExperienceChatOpenId then
        useChatOpenSessionLink(chatOpenId, tbl5.target, var41.currentSessionId)
    end
    local isChatEmpty = #var41.messages == 0
    local var42 = usePromptChipViewModel(var41, tbl5.target, bool2)
    local promptChips = var42.promptChips
    local isPromptChipsLoading = var42.isPromptChipsLoading
    local onPromptChipActivated = var42.onPromptChipActivated
    local onPromptChipExhausted = var42.onPromptChipExhausted
    local onComposerChanged = var42.onComposerChanged
    local isSendGated = var42.isSendGated
    local sendMessage = var41.sendMessage
    if FFlagBuildExperienceFTUXChipSendGuidance then
        sendMessage = React.useCallback(function()
            if var42.isSendGatedNow() then
                return false
            end
            return var41.sendMessage()
        end, { var42.isSendGatedNow, var41.sendMessage })
    end

    local modelPicker = if FFlagBuildExperienceModelPicker then useBuildModelSelection(
        tbl5.target.universeId,
        tbl5.target.modelSelectionDraftId,
        tbl5.modelPicker,
        var41.modelSessionModels,
        var41.hasPreparedModelSession,
        var41.internalTesting
    ) else nil

    if FFlagBuildExperienceAnalytics then
        local var44 = React.useRef(false)

        React.useEffect(function()
            local initialPrompt = tbl5.initialPrompt
            if var44.current or initialPrompt == nil or initialPrompt == "" then
                return
            end
            var41.setComposerText(initialPrompt)
            if var41.sendMessage() then
                var44.current = true
            end
        end, { tbl5.initialPrompt, var41.sendMessage, var41.setComposerText })
    end

    useChatPromptDraft(tbl5, var41, var42)
    local var44 = useChatPlaytestFooter(var41, "BuildChatPlaytestCta")
    local subagentTaskState = var41.subagentTaskState
    local hasTaskGroups = not (subagentTaskState == nil) and #subagentTaskState.groups > 0
    local bool8 = hasUserMessage(var41.messages)
    local var45 = var7 == PermissionsProtocol.Status.DENIED and not var9 and (not var15 or var17)
    local var46 = React.useRef(false)

    React.useEffect(function()
        if not engineFeature then
            return function() end
        end

        local isAssistantResponding = var45 and bool8 and var41.isAssistantResponding
        if isAssistantResponding and not var17 then
            var18(true)
            var16(true)
            BuildAppStorage.markPushNotificationsUpsellShown()
        elseif not isAssistantResponding and var17 then
            var18(false)
        end

        return function() end
    end, {
        var45,
        bool8,
        var41.isAssistantResponding,
        var15,
        var17
    })

    React.useEffect(function()
        local universeId2 = tbl5.target.universeId
        local var47 = var46.current and not var41.isAssistantResponding
        var46.current = var41.isAssistantResponding

        if not var47 or universeId2 == nil or universeId2 == 0 then
            return function() end
        end
        if FFlagBuildAdUpsell then
            task.defer(function()
                if var19.current then
                    fetchCachedUniverseSummary(universeId2)
                end
            end)
        else
            fetchCachedUniverseSummary(universeId2)
        end

        return function() end
    end, { tbl5.target.universeId, var41.isAssistantResponding })

    React.useEffect(function()
        if FFlagBuildExperienceMonetizationNativeUI and tbl5.isFocused == false then
            return
        end

        creatorAgentResumeStore.setActiveTarget({ universeId = tbl5.target.universeId, sessionId = tbl5.target.sessionId })

        return function()
            creatorAgentResumeStore.setActiveTarget(nil)
        end
    end, FFlagBuildExperienceMonetizationNativeUI
        and {
            creatorAgentResumeStore,
            tbl5.target.universeId or false,
            tbl5.target.sessionId or false,
            tbl5.isFocused ~= false
        }
        or { creatorAgentResumeStore, tbl5.target.universeId, tbl5.target.sessionId })

    local var47 = React.useCallback(function()
        if var41.textBoxRef.current then
            var41.textBoxRef.current.releaseFocus()
        end
    end, { var41.textBoxRef })

    local var48 = React.useCallback(function()
        var47()
        if tbl5.onOpenCreatorCreditPage ~= nil then
            tbl5.onOpenCreatorCreditPage()
        end
    end, { var47, tbl5.onOpenCreatorCreditPage })
    if tbl5.onOpenCreatorCreditPage == nil then
        var48 = nil
    end

    local var49 = if FFlagEnableBuildAdPromotion then React.useCallback(function()
        var47()
        if tbl5.onOpenGetUsersPage ~= nil then
            tbl5.onOpenGetUsersPage()
        end
    end, { var47, tbl5.onOpenGetUsersPage }) else nil

    if tbl5.onOpenGetUsersPage == nil then
        var49 = nil
    end
    local var50 = useCreatorCreditChatUpsellViewModel({
        namedTier = if FFlagBuildExperienceModelPicker and modelPicker and modelPicker.selectedId == "advanced" then if modelPicker.internalTesting then if modelPicker.internalTesting.isSelected then nil else "advanced" else "advanced" else nil,
        onOpenCreatorCreditPage = var48,
        outOfCreditsPromptFailureCount = if FFlagBuildExperienceModelPicker then if var41.fundingFailure then var41.fundingFailure.count else nil else var36.count,
        outOfCreditsPromptFailureReason = if FFlagBuildExperienceModelPicker then if var41.fundingFailure then var41.fundingFailure.reason else nil else var36.reason,
        isAssistantResponding = var41.isAssistantResponding
    })

    local var51 = (FFlagBuildAdUpsell or FFlagEnableBuildAdPromotion)
        and GameConfigurationLabels.getAudience(var2) == UniverseConfiguration.PrivacyType.Public
    local resolvedSessionId = if FFlagBuildAdUpsell or FFlagBuildExperienceLibrary then getResolvedSessionId(var41.messages, tbl5.target.sessionId, tbl5.target.universeId) else nil
    local var52 = if FFlagBuildAdUpsell then useAdUpsellChatViewModel({
        messages = var41.messages,
        isHistoryExhausted = var41.isHistoryExhausted,
        sessionId = resolvedSessionId,
        isPublic = var51,
        isPageVisible = tbl5.isFocused ~= false,
        universeId = tbl5.target.universeId
    }) else tbl3
    local onAdCampaignCreatedToastView = if FFlagBuildExperienceAdsAndRobuxTelemetry then useAdCampaignCreatedToastView(tbl5.target.universeId, resolvedSessionId, var49) else nil
    local var54 = if FFlagBuildAgentAdCampaignCard then useAgentAdCampaignChatViewModel(
        {
            universeId = tbl5.target.universeId,
            sessionId = resolvedSessionId,
            isPageVisible = tbl5.isFocused ~= false
        }
    ) else tbl4

    local onClose = React.useCallback(function()
        var47()
        tbl5.onClose()
    end, { var47, tbl5.onClose })

    local onOverflowMenuAction = React.useCallback(function(arg1)
        if arg1.type == "openPage" then
            var47()
            if tbl5.onOpenConfigurationPage then
                tbl5.onOpenConfigurationPage(arg1.page)
            end
        elseif arg1.type == "openInvitePicker" then
            var47()
            if tbl5.onOpenInvitePicker then
                tbl5.onOpenInvitePicker()
            end
        elseif arg1.type == "openInviteManagement" then
            var47()
            if tbl5.onOpenInviteManagement then
                tbl5.onOpenInviteManagement()
            end
        end
    end, {
        var47,
        tbl5.onOpenConfigurationPage,
        tbl5.onOpenInvitePicker,
        tbl5.onOpenInviteManagement
    })

    local var57 = if FFlagBuildExperiencePlaytestCardPublishCta then React.useCallback(function()
        onOverflowMenuAction({ type = "openPage", page = "publish" })
    end, { onOverflowMenuAction }) else nil

    local onOpenLibrary = React.useCallback(function()
        var47()
        if tbl5.onOpenLibrary ~= nil then
            tbl5.onOpenLibrary(resolvedSessionId)
        end
    end, { var47, tbl5.onOpenLibrary, resolvedSessionId })

    local onPlayActivated = React.useCallback(function()
        sendBuildExperienceEvent(
            if FFlagBuildEventsUpdate1 then "PLAYTEST_CLICK" else "PLAY_CLICK",
            {
                universeId = tbl5.target.universeId,
                placeId = var41.playtestPlaceId
            },
            FFlagBuildEventsUpdate1 and { context = "app_header" } or nil
        )

        if var41.launchPlaytest then
            var41.launchPlaytest("BuildChatPage")
        end
    end, { var41.launchPlaytest, var41.playtestPlaceId, tbl5.target.universeId })

    local onOpenAgentsPage = React.useCallback(function()
        var47()
        tbl5.onOpenAgentsPage(subagentTaskState or tbl1)
    end, { var47, tbl5.onOpenAgentsPage, subagentTaskState })

    local onChipActivated = React.useCallback(function(str1: string)
        var47()
        var4(str1)
    end, { var47 })

    local tbl8 = {
        target = target,
        agentSpecVersion = var41.agentSpecVersion,
        setAgentSpecVersion = var41.setAgentSpecVersion,
        keyboardOverlap = var30,
        onPageMetricsChanged = onPageMetricsChanged,
        selectedChipGroupName = selectedChipGroupName,
        onChipActivated = onChipActivated,
        onChipBottomSheetClose = function()
            var4(nil)
        end,
        onClose = onClose,
        onOpenLibrary = onOpenLibrary,
        isLibraryDisabled = FFlagBuildExperienceLibrary and (tbl5.target.universeId == nil or bool3),
        onOverflowMenuAction = onOverflowMenuAction,
        onPlayActivated = onPlayActivated,
        onOpenAgentsPage = onOpenAgentsPage,
        onOpenCreatorCreditPage = var48,
        onOpenGetUsersPage = var49,
        onAdCampaignCreatedToastView = onAdCampaignCreatedToastView,
        isUniversePublic = var51,
        buildOverflowMenuStore = buildOverflowMenuStore,
        messages = var41.messages,
        localToolActions = var41.localToolActions,
        answerForm = if FFlagBuildExperienceAnswerForm then var41.answerForm else nil,
        onSubmitAnswerText = if FFlagBuildExperienceAnswerForm then var41.submitAnswerText else nil,
        clockBinding = var41.clockBinding,
        onPlaytest = var44.onPlaytest
    }

    if tbl5.onOpenConfigurationPage == nil then
        var57 = nil
    end

    tbl8.onPublish = var57
    tbl8.isPlaytestLoading = var44.isPlaytestLoading
    tbl8.isPlaytestDisabled = bool4
    tbl8.showPushNotificationsUpsell = if engineFeature then var17 and var45 else var45

    tbl8.isPushNotificationsRequestPending = isPushNotificationsRequestPending
    tbl8.shouldOpenPushNotificationsSettings = shouldOpenPushNotificationsSettings
    tbl8.onNotifyMe = onNotifyMe
    tbl8.onOpenPushNotificationsSettings = onOpenPushNotificationsSettings
    tbl8.onNotNow = onNotNow
    tbl8.showBuyMoreRobuxCard = var50.showBuyMoreRobuxCard
    tbl8.buyMoreRobuxCardTitle = var50.buyMoreRobuxCardTitle
    tbl8.buyMoreRobuxCardDescription = var50.buyMoreRobuxCardDescription
    tbl8.buyMoreRobuxCardPrimaryActionText = var50.buyMoreRobuxCardPrimaryActionText
    tbl8.onBuyMoreRobuxCardPrimaryAction = var50.onBuyMoreRobuxCardPrimaryAction
    tbl8.buyMoreRobuxCardSecondaryActionText = var50.buyMoreRobuxCardSecondaryActionText
    tbl8.onBuyMoreRobuxCardSecondaryAction = var50.onBuyMoreRobuxCardSecondaryAction
    tbl8.adUpsellCards = var52.adUpsellCards
    tbl8.adUpsellCongratsAnchorIndex = var52.adUpsellCongratsAnchorIndex
    tbl8.adUpsellFreePromotionsRemaining = var52.adUpsellFreePromotionsRemaining
    tbl8.isAdUpsellCreatePending = var52.isAdUpsellCreatePending
    tbl8.isAdUpsellCreateDisabled = bool5
    tbl8.isAdCampaignSheetOpen = var52.isAdCampaignSheetOpen
    tbl8.hasAdCampaignCreateError = var52.hasAdCampaignCreateError
    tbl8.adCampaignCreateErrorKind = var52.adCampaignCreateErrorKind
    tbl8.adCampaignAttemptedOption = if FFlagBuildAdsFundedNotCreatedError then var52.adCampaignAttemptedOption else nil

    tbl8.adCampaignDurationDays = var52.adCampaignDurationDays
    tbl8.adCampaignEstimatedPriceRobux = var52.adCampaignEstimatedPriceRobux
    tbl8.adCampaignOffers = var52.adCampaignOffers
    tbl8.adCampaignRunStartTimeMs = var52.adCampaignRunStartTimeMs
    tbl8.adCampaignRunEndTimeMs = var52.adCampaignRunEndTimeMs
    tbl8.isAdCampaignCreatedToastVisible = var52.isAdCampaignCreatedToastVisible
    tbl8.onAdCampaignCreatedToastDismiss = var52.onAdCampaignCreatedToastDismiss
    tbl8.onAdUpsellCreate = var52.onAdUpsellCreate
    tbl8.onAdUpsellDismiss = var52.onAdUpsellDismiss
    tbl8.onAdUpsellImpression = var52.onAdUpsellImpression
    tbl8.onAdCampaignSheetClose = var52.onAdCampaignSheetClose
    tbl8.onAdCampaignSheetCreate = var52.onAdCampaignSheetCreate
    tbl8.isAgentAdCampaignSheetOpen = var54.isSheetOpen
    tbl8.isAgentAdCampaignCreatePending = var54.isCreatePending
    tbl8.hasAgentAdCampaignCreateError = var54.hasCreateError
    tbl8.agentAdCampaignCreateErrorKind = var54.createErrorKind
    tbl8.agentAdCampaignOffers = var54.campaignOffers
    tbl8.agentAdCampaignRunStartTimeMs = var54.runStartTimeMs
    tbl8.onAgentAdCampaignOfferSelected = var54.onOfferSelected
    tbl8.getAgentAdCampaignCardState = var54.getCardState
    tbl8.isAgentAdCampaignCreateDisabled = if bool5 then tbl4.isCreateDisabled else var54.isCreateDisabled

    tbl8.agentAdCampaignAttemptedOption = var54.attemptedOption
    if bool5 then
        var49 = nil
    end

    tbl8.onAgentAdCampaignActive = var49
    tbl8.onAgentAdCampaignSheetClose = var54.onSheetClose
    tbl8.onAgentAdCampaignSheetCreate = var54.onSheetCreate
    tbl8.isAdUpsellVisible = tbl5.isFocused ~= false
    tbl8.isChatEmpty = isChatEmpty
    tbl8.isHistoryLoading = var41.isHistoryLoading or var32
    tbl8.isNewGameTarget = bool1
    tbl8.hasPublishedTurn = var41.hasPublishedTurn
    tbl8.hasPublishedVersion = not (var2 == nil) and var2.isActive
    tbl8.hasTaskGroups = hasTaskGroups
    tbl8.taskState = subagentTaskState
    tbl8.scrollingFrameRef = var41.setScrollingFrame
    tbl8.anchorScrollToInstance = var41.anchorScrollToInstance
    tbl8.onChatViewportChanged = onChatViewportChanged
    tbl8.isChatScrollable = isChatScrollable
    tbl8.modelPicker = modelPicker
    tbl8.composerText = var41.composerText
    tbl8.composerErrorText = var41.composerErrorText
    tbl8.onComposerChanged = onComposerChanged
    tbl8.ftuxGuidanceText = var42.guidanceText
    if not FFlagBuildExperienceFTUXChipSendGuidance then
        isSendGated = nil
    end

    tbl8.isFtuxSendGated = isSendGated
    tbl8.promptChips = promptChips
    tbl8.isPromptChipsLoading = isPromptChipsLoading
    tbl8.onPromptChipActivated = onPromptChipActivated
    tbl8.onPromptChipExhausted = onPromptChipExhausted
    tbl8.composerImages = var41.composerImages
    tbl8.onComposerImagesChanged = var41.setComposerImages
    tbl8.onRetryComposerImage = var41.retryComposerImage
    tbl8.composerResourceAttachments = var41.composerResourceAttachments
    tbl8.onRemoveComposerResourceAttachment = var41.removeComposerResourceAttachmentAtIndex
    tbl8.isComposerSendBlocked = var41.isComposerSendBlocked
    tbl8.textBoxRef = var41.textBoxRef
    tbl8.isAssistantResponding = var41.isAssistantResponding
    tbl8.canStopAssistantResponse = var41.canStopAssistantResponse
    tbl8.canSendWhileResponding = var41.canSendWhileResponding
    tbl8.isChatReadOnly = bool2
    tbl8.chatPermissions = var31
    tbl8.onSend = sendMessage
    tbl8.onStop = var41.stopAssistantResponse
    tbl8.statusChipGap = var1.Gap.Small
    tbl8.paddingBottom = var1.Padding.Small + var30
    return tbl8
end

return useBuildChatPageViewModel
