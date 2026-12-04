-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:31:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local ServerTriggeredModalsParent = ServerTriggeredModals.Parent

local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local _PromptsTypes = require(script.Parent.Types.PromptsTypes)
local SduiSharedUtilities = require(ServerTriggeredModalsParent.SduiSharedUtilities)
local UrlBuilder = require(ServerTriggeredModalsParent.UrlBuilder).UrlBuilder
local UrlBase = require(ServerTriggeredModalsParent.UrlBuilder).UrlBase

local NativePushNotificationPermissionPrompt = require(ServerTriggeredModalsParent.NotificationsUpsell).NativePushNotificationPermissionPrompt
local ChatPushUpsellLegacyPrompt = require(ServerTriggeredModalsParent.NotificationsUpsell).ChatPushUpsellLegacyPrompt

local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local parsePageEntriesFromResponse = SduiSharedUtilities.SduiProtobufResponseHelpers.parsePageEntriesFromResponse

local FFlagSduiAllowNoConfigsBuilt = require(ServerTriggeredModalsParent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiExtendedCapabilitiesPrompts = require(ServerTriggeredModalsParent.SharedFlags).FFlagSduiExtendedCapabilitiesPrompts

local FFlagPushNotificationsUpsellHomePromptsExperiment = require(ServerTriggeredModalsParent.SharedFlags).FFlagPushNotificationsUpsellHomePromptsExperiment
local FFlagSplitPaneEducationalTour = require(ServerTriggeredModalsParent.SharedFlags).FFlagSplitPaneEducationalTour
local SplitPaneTourPrompt = if FFlagSplitPaneEducationalTour then require(script.Parent.SplitPaneTourPrompt) else nil
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPrompt = if FFlagPlusUpsellSheetHomePrompt then require(script.Parent.PlusUpsellSheetPrompt) else nil
local FFlagPromptsEdpOpenReplaceOnFetch = require(ServerTriggeredModalsParent.SharedFlags).FFlagPromptsEdpOpenReplaceOnFetch
local FFlagChatPushUpsellPromptsEnabled = require(ServerTriggeredModalsParent.SharedFlags).FFlagChatPushUpsellPromptsEnabled

local function getPromptsUrl(entryPoint, input, promptStyles)
    local query = { entryPoint = entryPoint }

    if promptStyles ~= nil then
        query.promptStyle = table.concat(promptStyles, ",")
    end
    local var1 = UrlBuilder.new({ base = UrlBase.APIS, path = "modals-api/v1/prompts", query = query })()
    if input == nil then
        return var1
    end

    return `{var1}&clientAttributes={HttpService:UrlEncode(HttpService:JSONEncode(input))}`
end

local function isChatLandingRequest(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    return FFlagChatPushUpsellPromptsEnabled and arg1.entryPoint == PromptsEntryPoint.ChatLandingOpen
end

local function getParsePageEntriesFromResponse(arg1)
    if isChatLandingRequest(arg1) then
        return function(arg2)
            ChatPushUpsellLegacyPrompt.handlePromptsResponse(arg2)
            return parsePageEntriesFromResponse(arg2)
        end
    end

    if arg1.entryPoint ~= PromptsEntryPoint.HomepageLaunch
        or not (FFlagPushNotificationsUpsellHomePromptsExperiment and NativePushNotificationPermissionPrompt.isEnabled()
            or FFlagSplitPaneEducationalTour
            or FFlagPlusUpsellSheetHomePrompt)
    then
        return nil
    end

    return function(arg2)
        if FFlagPushNotificationsUpsellHomePromptsExperiment and NativePushNotificationPermissionPrompt.isEnabled() then
            NativePushNotificationPermissionPrompt.handlePromptsResponse(arg2)
        end
        if FFlagSplitPaneEducationalTour then
            SplitPaneTourPrompt.handlePromptsResponse(arg2)
        end
        if FFlagPlusUpsellSheetHomePrompt then
            PlusUpsellSheetPrompt.handlePromptsResponse(arg2)
        end
        return parsePageEntriesFromResponse(arg2)
    end
end

local function fetchPrompts(arg1, bool1: boolean?)
    local serviceContractsProto = require(ServerTriggeredModalsParent.ServiceContractsProto)
    local getEligiblePromptsResponse = serviceContractsProto.apppageplatform.prompts.prompts.GetEligiblePromptsResponse
    local getEligiblePromptsRequest = serviceContractsProto.apppageplatform.prompts.prompts.GetEligiblePromptsRequest
    local clientCapabilities = if FFlagSduiExtendedCapabilitiesPrompts then SduiSharedUtilities.SduiCapabilities.buildClientCapabilities() else nil
    local tbl1 = {
        entry_points = { arg1.entryPoint },
        client_attributes = arg1.clientAttributes,
        client_capabilities = clientCapabilities,
        prompt_styles = arg1.promptStyles
    }

    getSduiApiStore().fetchIfNeeded({
        responseType = SduiResponseType.ProtobufJson,
        url = if FFlagSduiExtendedCapabilitiesPrompts then UrlBuilder.new({ base = UrlBase.APIS, path = "modals-api/v1/prompts" })() else getPromptsUrl(arg1.entryPoint, arg1.clientAttributes, arg1.promptStyles),
        surfaceKey = arg1.surfaceKey,
        configKey = arg1.configKey,
        clearOnEmptyResponse = arg1.clearOnEmptyResponse,
        replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then arg1.replaceOnFetch else nil,
        allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then arg1.allowNoConfigsBuilt else nil,
        loadTimer = arg1.loadTimer,
        apiProto = getEligiblePromptsResponse,
        parsePageEntriesFromResponse = getParsePageEntriesFromResponse(arg1),
        postConfig = FFlagSduiExtendedCapabilitiesPrompts
            and {
                contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Proto,
                protoMessage = getEligiblePromptsRequest,
                body = getEligiblePromptsRequest.new(tbl1)
            }
            or nil
    }, bool1)
end

return fetchPrompts
