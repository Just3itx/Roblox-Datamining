-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResults = script:FindFirstAncestor("SearchResults")
local SearchResultsParent = SearchResults.Parent

local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore

local AddSystemInfoToArgs = require(SearchResultsParent.DiscoveryUtils).AddSystemInfoToArgs
local getSearchViewportSize = require(SearchResultsParent.DiscoveryUtils).getSearchViewportSize
local getSearchResultsPageUrl = require(script.Parent.getSearchResultsPageUrl)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)

local FFlagSearchEmphasisViewportSdui = require(SearchResults.Flags.FFlagSearchEmphasisViewportSdui)

local var1 = nil

local function getViewportSnapshot(str1: string)
    if var1 == nil then
        var1 = setmetatable({}, { __mode = "k" })
    end
    local var2 = var1
    local var3 = getSduiApiStore().getData(str1)
    local var4 = var2[var3]
    if var4 ~= nil then
        return var4
    end

    local searchViewportSize = getSearchViewportSize()

    if searchViewportSize ~= nil then
        var2[var3] = searchViewportSize
    end
    return searchViewportSize
end

local SharedFlags = require(SearchResultsParent.SharedFlags)
local FFlagSduiSearchClientTemplateCache = SharedFlags.FFlagSduiSearchClientTemplateCache
local FFlagSduiSearchGuidedPills = SharedFlags.FFlagSduiSearchGuidedPills
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)

local function buildPostBody(searchQuery: string, sessionId: string, globalSessionId: string, cachedRobloxComponentToTemplateId, vector2: Vector2?, str1: string?)
    local tbl1 = {
        searchQuery = searchQuery,
        sessionId = sessionId,
        globalSessionId = globalSessionId,
        clientCapabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities():jsonEncode()
    }
    AddSystemInfoToArgs(tbl1)
    if FFlagSearchEmphasisViewportSdui and vector2 ~= nil then
        tbl1.viewportWidth = vector2.X
        tbl1.viewportHeight = vector2.Y
    end

    if FFlagSduiSearchClientTemplateCache
        and cachedRobloxComponentToTemplateId ~= nil
        and next(cachedRobloxComponentToTemplateId) ~= nil
    then
        tbl1.cachedRobloxComponentToTemplateId = cachedRobloxComponentToTemplateId
    end
    if FFlagSduiSearchGuidedPills and str1 ~= nil then
        local selectedOption = SduiSearchGuidedPillScope.getSelectedOptionForRequest(str1)
        if selectedOption ~= nil then
            local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(str1)
            local guidedSearchContext = { selectedOption = selectedOption, suggestions = 0 }
            if suggestionsForRequest == nil or not (#suggestionsForRequest > 0) then
                suggestionsForRequest = nil
            end

            guidedSearchContext.suggestions = suggestionsForRequest
            tbl1.guidedSearchContext = guidedSearchContext
        end
    end

    return tbl1
end

local function fetchSearchResultsPageIfNeeded(searchQuery: string, sessionId: string, globalSessionId: string, loadTimer, bool1: boolean?)
    local var2 = if FFlagSduiSearchClientTemplateCache then getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage) else nil
    local url = getSearchResultsPageUrl(searchQuery, sessionId, globalSessionId)
    local configKey = getSearchResultsPageConfigKey(sessionId)
    local viewportSnapshot = if FFlagSearchEmphasisViewportSdui then getViewportSnapshot(configKey) else nil

    local searchResultsPage = require(SearchResultsParent.ServiceContractsProto).apppageplatform.search.search_results_page

    local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
    local tbl1 = {
        responseType = SduiResponseType.Protobuf,
        url = url,
        surfaceKey = AppPage.SearchPage,
        configKey = configKey,
        loadTimer = loadTimer,
        apiProto = searchResultsPage.GetSearchResultsPageResponse,
        enableTemplateCache = if FFlagSduiSearchClientTemplateCache then true else nil,
        enableStreaming = true,
        mergeStrategy = SduiSharedUtilities.streamingFeedMergeStrategy,
        postConfig = 0,
        buildRefreshPostBody = 0
    }
    local postConfig = {
        contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Json,
        body = 0
    }
    local func1 = buildPostBody

    if not FFlagSduiSearchClientTemplateCache then
        var2 = nil
    end

    postConfig.body = func1(
        searchQuery,
        sessionId,
        globalSessionId,
        var2,
        viewportSnapshot,
        if FFlagSduiSearchGuidedPills then configKey else nil
    )
    tbl1.postConfig = postConfig

    tbl1.buildRefreshPostBody = FFlagSduiSearchGuidedPills and function()
        local func2 = buildPostBody
        local str1 = searchQuery
        local str2 = sessionId
        local str3 = globalSessionId
        local var3 = if FFlagSduiSearchClientTemplateCache then getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage) else nil
        local var4 = viewportSnapshot

        if not var4 then
            if FFlagSearchEmphasisViewportSdui then
                var4 = getViewportSnapshot(configKey)
            else
                var4 = nil
            end
        end

        return (func2(str1, str2, str3, var3, var4, configKey))
    end or nil

    fetchIfNeeded(tbl1, bool1)
end

return fetchSearchResultsPageIfNeeded
