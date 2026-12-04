-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:21:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ServerDrivenUiParent = script:FindFirstAncestor("ServerDrivenUi").Parent

local AppPage = require(ServerDrivenUiParent.RobloxAppEnums).AppPage
local SearchResults = require(ServerDrivenUiParent.SearchResults)
local SduiCoreSystem = require(ServerDrivenUiParent.SduiCoreSystem)
local SduiSharedUtilities = require(ServerDrivenUiParent.SduiSharedUtilities)

local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local searchGuidedPillRequest = SearchResults.searchGuidedPillRequest

local SearchPage = AppPage.SearchPage

local function reportInvalidActionParams(arg1, message: string, propName: string?) -- Luacid: Inlined by compiler; 4 call sites recovered
    arg1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = SduiActionType.RefreshSearchResultsGuidedPill,
            message = message,
            propName = propName
        },
        arg1.appPage
    )
end

local function SduiRefreshSearchResultsGuidedPillAction(arg1, _, arg2)
    local actionParams = if arg1 then arg1.actionParams or nil else nil

    if actionParams == nil then
        reportInvalidActionParams(arg2, "Missing actionParams", nil)
        return nil
    end

    local configKey = arg2.configKey
    if typeof(configKey) ~= "string" or configKey == "" then
        reportInvalidActionParams(arg2, `Invalid or missing configKey: {configKey}`, "configKey")
        return nil
    end

    local selectedOption = actionParams.selectedOption
    if typeof(selectedOption) ~= "string" or selectedOption == "" then
        reportInvalidActionParams(arg2, `Invalid or missing selectedOption: {selectedOption}`, "selectedOption")
        return nil
    end

    local loadTimer = SduiLoadTimer.createLoadTimer(SearchPage)
    loadTimer.start("refresh")

    local suggestions = actionParams.suggestions
    if typeof(suggestions) ~= "table" then
        suggestions = nil
    end

    local var1 = searchGuidedPillRequest.tapPill({
        configKey = configKey,
        selectedOption = selectedOption,
        loadTimer = loadTimer,
        suggestions = suggestions,
        onUnknownOption = function()
            reportInvalidActionParams(arg2, `Unknown selectedOption: {selectedOption}`, "selectedOption")
        end
    })
    if not var1 then
        return nil
    end
    var1:finally(function()
        loadTimer.logRefreshComplete()
    end)
    return var1
end

return SduiRefreshSearchResultsGuidedPillAction
