-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:23:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local FFlagSduiUseInputData = require(SearchResultsParent.SharedFlags).FFlagSduiUseInputData

local React = require(SearchResultsParent.React)
local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(SearchResultsParent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger

local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local useInputData = SduiSharedUtilities.useInputData
local useUiStatus = SduiSharedUtilities.useUiStatus
local UiStatus = SduiSharedUtilities.UiStatus

local function useIsSearchResultsPageEmpty(str1: string)
    local var1 = useUiStatus(str1)
    local var2 = if FFlagSduiUseInputData then useInputData(str1, "search_results_feed") else nil

    local var3, var4 = React.useMemo(function(): (boolean, boolean)
        if var1 ~= UiStatus.Resolved or typeof(var2) ~= "table" then
            return false, false
        end

        local entryOrder = var2.entry_order
        local entryMap = var2.entry_map
        local bool1 = typeof(entryMap) == "table" and next(entryMap) ~= nil

        if entryOrder == nil then
            return not bool1, false
        end

        local bool2 = typeof(entryOrder) == "table" and next(entryOrder) ~= nil
        return not (bool2 and bool1), bool2 ~= bool1
    end, { var1, var2 })

    React.useEffect(function()
        if var4 then
            SduiLogger.reportError(SduiErrors.SduiErrorType.InvalidFeedInResponse, {
                message = "SDUI search results feed empty with mismatched entry_order/entry_map",
                name = "useIsSearchResultsPageEmpty"
            }, AppPage.SearchPage)
        end
    end, { var4 })

    return var3
end

return useIsSearchResultsPageEmpty
