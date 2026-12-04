-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage

local function getSearchResultsPageConfigKey(str1: string)
    return AppPage.SearchPage .. "-" .. str1
end

return getSearchResultsPageConfigKey
