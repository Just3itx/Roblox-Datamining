-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UserInputService = game:GetService("UserInputService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local InExperienceCloudPlayParent = InExperienceCloudPlay.Parent
local TelemetryService = require(InExperienceCloudPlayParent.MockableProxyServices).TelemetryService
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)

local lastUpdated = { 2026, 11, 13 }

local tbl2 = {
    WeakConnectionSnackbarShown = {
        eventName = "coreui_cloudplay_weak_connection_snackbar_shown",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayWeakConnectionSnackbarShownThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Weak connection snackbar shown during a Cloud Play or Restyle stream",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    DisconnectDialogShown = {
        eventName = "coreui_cloudplay_disconnect_dialog_shown",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogShownThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Dialog shown after a Cloud Play or Restyle stream ends unexpectedly or runs out of time",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    DisconnectDialogAction = {
        eventName = "coreui_cloudplay_disconnect_dialog_action",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogActionThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Action taken on the Cloud Play or Restyle disconnect dialog, action can be play or leave",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    JoinWithoutCloudPlayActions = {
        eventName = "coreui_cloudplay_join_without_cloudplay_actions",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayJoinWithoutCloudPlayActionsThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "User chose whether to leave Cloud Play and join the experience locally",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    UnsuccessfulJoinSnackbarShown = {
        eventName = "coreui_cloudplay_unsuccessful_join_snackbar_shown",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarShownThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Snackbar shown in a locally launched experience after Cloud Play or Restyle failed to start",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    UnsupportedFeatureShown = {
        eventName = "coreui_cloudplay_unsupported_feature_shown",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("CloudPlayUnsupportedFeatureShownThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "User reached a feature that is unavailable on the Cloud Client, feature can be gallery, capture, or self_view",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    RestyleChipShown = {
        eventName = "coreui_restyle_chip_shown",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("RestyleChipShownThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Restyle TopBar chip shown for the first time in a Restyle session",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    RestylePopoverOpen = {
        eventName = "coreui_restyle_popover_open",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("RestylePopoverOpenThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Restyle TopBar popover opened",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    RestylePopoverClose = {
        eventName = "coreui_restyle_popover_close",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("RestylePopoverCloseThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Restyle TopBar popover closed, source can be chip, outside, or hidden",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    RestyleToggle = {
        eventName = "coreui_restyle_toggle",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("RestyleToggleThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Restyle filter toggled on or off from the TopBar popover",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    },
    RestyleSessionSummary = {
        eventName = "coreui_restyle_session_summary",
        backends = { "EventIngest" },
        throttlingPercentage = game:DefineFastInt("RestyleSessionSummaryThrottleHundredthsPercent", 10000),
        lastUpdated = lastUpdated,
        description = "Sent once per Restyle session when the timer reaches zero or the Restyle chip unmounts",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle"
    }
}

local standardizedFields = { "addPlaySessionId", "addSessionInfo" }

local function getCloudClientContext()
    local cloudClientService = getCloudClientService()
    local isRobloxRealityEnvironment = not (cloudClientService == nil) and cloudClientService.IsRobloxRealityEnvironment
    return {
        placeId = game.PlaceId,
        universeId = game.GameId,
        sessionType = if isRobloxRealityEnvironment then "restyle" else "cloud",
        isRestyleActive = if cloudClientService and isRobloxRealityEnvironment then cloudClientService.RobloxRealityFilterEnabled else false,
        sessionElapsedSeconds = if cloudClientService and cloudClientService.IsCloudClient then cloudClientService:GetSessionElapsedTime() else nil
    }
end

local function getRestyleTimeFields()
    local cloudClientService = getCloudClientService()
    if not cloudClientService or cloudClientService.SessionTimeLimit <= 0 then
        return {}
    end
    return {
        session_time_limit_seconds = math.floor(cloudClientService.SessionTimeLimit),
        time_remaining_seconds = math.max(0, math.ceil(cloudClientService.SessionTimeLimit - cloudClientService:GetSessionElapsedTime()))
    }
end

local function logEvent(tbl4, tbl5, tbl6)
    local customFields = table.clone(tbl6)
    if tbl5 then
        local var2 = if tbl5.placeId then tonumber(tbl5.placeId) else nil
        customFields.place_id = var2
        local var3 = if tbl5.universeId then tonumber(tbl5.universeId) else nil
        customFields.universe_id = var3
        customFields.session_type = tbl5.sessionType
        customFields.is_restyle_active = tbl5.isRestyleActive
        local var4 = if tbl5.sessionElapsedSeconds then math.floor(tbl5.sessionElapsedSeconds) else nil
        customFields.session_elapsed_seconds = var4
    end

    TelemetryService:LogEvent(tbl4, { standardizedFields = standardizedFields, customFields = customFields })
end

local function logRestyleEvent(tbl4, tbl5) -- Luacid: Inlined by compiler; 5 call sites recovered
    local restyleTimeFields = getRestyleTimeFields()
    for value, value2 in tbl5 do
        restyleTimeFields[value] = value2
    end
    logEvent(tbl4, getCloudClientContext(), restyleTimeFields)
end

local module = { getCloudClientContext = getCloudClientContext }

function module.logWeakConnectionSnackbarShown(tbl4, stage: string, weakDurationSeconds: number)
    logEvent(tbl2.WeakConnectionSnackbarShown, tbl4, { stage = stage, weak_duration_seconds = weakDurationSeconds })
end

function module.logDisconnectDialogShown(tbl4, dialogType: string, disconnectReason: string?)
    logEvent(tbl2.DisconnectDialogShown, tbl4, { dialog_type = dialogType, disconnect_reason = disconnectReason })
end

function module.logDisconnectDialogAction(tbl4, dialogType: string, action: string)
    logEvent(tbl2.DisconnectDialogAction, tbl4, { dialog_type = dialogType, action = action })
end

function module.logJoinWithoutCloudPlayAction(tbl4, actionType: string)
    logEvent(tbl2.JoinWithoutCloudPlayActions, tbl4, { action_type = actionType })
end

function module.logUnsuccessfulJoinSnackbarShown(sessionType: string?, reason: string)
    logEvent(tbl2.UnsuccessfulJoinSnackbarShown, {
        placeId = game.PlaceId,
        universeId = game.GameId,
        sessionType = sessionType,
        isRestyleActive = not (sessionType == "cloud") and nil
    }, { reason = reason })
end

function module.logUnsupportedFeatureShown(feature: string)
    logEvent(tbl2.UnsupportedFeatureShown, getCloudClientContext(), { feature = feature })
end

function module.logRestyleChipShown()
    logRestyleEvent(tbl2.RestyleChipShown, {})
end

function module.logRestylePopoverOpened()
    logRestyleEvent(tbl2.RestylePopoverOpen, { input_type = UserInputService:GetLastInputType().Name })
end

function module.logRestylePopoverClosed(source: string, num1: number)
    logRestyleEvent(tbl2.RestylePopoverClose, { source = source, open_duration_ms = math.floor(num1) })
end

function module.logRestyleToggled(enabled: boolean, toggleCountInSession: number)
    logRestyleEvent(tbl2.RestyleToggle, { enabled = enabled, toggle_count_in_session = toggleCountInSession })
end

function module.logRestyleSessionSummary(tbl4)
    local restyleSessionSummary = tbl2.RestyleSessionSummary
    local tbl5 = {
        end_reason = tbl4.endReason,
        filter_enabled_at_end = tbl4.filterEnabledAtEnd,
        seconds_with_filter_off = math.floor(tbl4.secondsWithFilterOff),
        toggle_count = tbl4.toggleCount,
        popover_open_count = tbl4.popoverOpenCount
    }
    logRestyleEvent(restyleSessionSummary, tbl5)
end

return module
