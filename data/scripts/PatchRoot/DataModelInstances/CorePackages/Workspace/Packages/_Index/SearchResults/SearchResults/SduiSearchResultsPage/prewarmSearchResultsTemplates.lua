-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:23:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiCoreSystem = require(SearchResultsParent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local function prewarmSearchResultsTemplates()
    local loadTimer = SduiLoadTimer.createLoadTimer(`{AppPage.SearchPage}Prewarm`)
    loadTimer.start("preload")

    local var1 = SduiSharedUtilities.fetchSduiTemplates({ surfaceKeys = { AppPage.SearchPage }, loadTimer = loadTimer })

    var1:catch(function(arg1)
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
            {
                message = SduiParseHelpers.stringifyValue(arg1),
                name = AppPage.SearchPage
            },
            AppPage.SearchPage
        )
    end)
    return var1
end

return prewarmSearchResultsTemplates
