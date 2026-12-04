-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local Url = require(SearchResultsParent.Http).Url
local UrlBuilder = require(SearchResultsParent.UrlBuilder).UrlBuilder
local AddSystemInfoToArgs = require(SearchResultsParent.DiscoveryUtils).AddSystemInfoToArgs

local urlBuilder = UrlBuilder.new({ base = Url.APIS_URL, path = "search-api/v1/search-results-page-stream" })

local function getSearchResultsPageUrl(searchQuery: string, sessionId: string, globalSessionId: string)
    local tbl1 = {
        searchQuery = searchQuery,
        sessionId = sessionId,
        globalSessionId = globalSessionId
    }
    AddSystemInfoToArgs(tbl1)

    return UrlBuilder.addQueryString(urlBuilder(), tbl1)
end

return getSearchResultsPageUrl
