-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage
local SduiLoadTimer = require(SearchResultsParent.SduiSharedUtilities).SduiLoadTimer

local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)

local function navigateToSearchResults(str1: string, str2: string, str3: string, callback: (...any) -> (...any))
    if str1 ~= nil and str1 ~= "" then
        local loadTimer = SduiLoadTimer.createLoadTimer(AppPage.SearchPage)
        loadTimer.start("navigate")
        fetchSearchResultsPageIfNeeded(str1, str2, str3, loadTimer)
    end

    callback()
end

return navigateToSearchResults
