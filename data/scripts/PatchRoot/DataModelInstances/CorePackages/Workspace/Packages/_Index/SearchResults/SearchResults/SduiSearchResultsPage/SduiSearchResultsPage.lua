-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:23:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local React = require(SearchResultsParent.React)
local useLocalization = require(SearchResultsParent.Localization).Hooks.useLocalization
local UIBlox = require(SearchResultsParent.UIBlox)
local EmptyState = UIBlox.App.Indicator.EmptyState
local Images = UIBlox.App.ImageSet.Images
local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local AppPage = require(SearchResultsParent.RobloxAppEnums).AppPage
local CompositionTags = require(SearchResultsParent.AppComposition).CompositionTags
local _VideoUtils = require(SearchResultsParent.VideoUtils)
local FFlagSduiPageEntryPointResolvedSlot = require(SearchResultsParent.SharedFlags).FFlagSduiPageEntryPointResolvedSlot
local FFlagSduiSearchGuidedPills = require(SearchResultsParent.SharedFlags).FFlagSduiSearchGuidedPills
local FFlagSduiReleaseSearchResultsPageState = require(SearchResultsParent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local FFlagLuaAppSduiSearchResultsVideoPreview = require(SearchResultsParent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview

local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)
local useIsSearchResultsPageEmpty = require(script.Parent.useIsSearchResultsPageEmpty)
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)
local searchGuidedPillRequest = require(script.Parent.GuidedPill.searchGuidedPillRequest)

local SearchPage = AppPage.SearchPage
local iconsStatusOof_xlarge = Images["icons/status/oof_xlarge"]

return React.memo(function(tbl1) -- name: SduiSearchResultsPage
    local searchKeyword = tbl1.searchKeyword
    local searchUuid = tbl1.searchUuid
    local globalSessionId = tbl1.globalSessionId
    local pageTopPadding = tbl1.pageTopPadding
    local configKey = getSearchResultsPageConfigKey(searchUuid)

    local pageTimer = React.useMemo(function()
        return SduiLoadTimer.createLoadTimer(SearchPage)
    end, { configKey })

    React.useEffect(function()
        if searchKeyword and searchKeyword ~= "" then
            fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, pageTimer)
        end
    end, {
        searchKeyword,
        searchUuid,
        globalSessionId,
        pageTimer
    })
    if FFlagSduiSearchGuidedPills then
        React.useMemo(function()
            return getSduiClientPageScope(configKey)
        end, { configKey })
    end
    if FFlagSduiReleaseSearchResultsPageState then
        React.useEffect(function()
            return function()
                if FFlagSduiSearchGuidedPills then
                    SduiSearchGuidedPillScope.clear(configKey)
                end
                getSduiApiStore().releaseConfigKey(configKey)
            end
        end, { configKey })
    end

    local useCallback = React.useCallback
    local function func1()
        if not searchKeyword or searchKeyword == "" then
            return
        end
        local loadTimer = SduiLoadTimer.createLoadTimer(SearchPage)
        loadTimer.start("refresh")
        if not FFlagSduiSearchGuidedPills then
            fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, loadTimer, true)
            return
        end

        searchGuidedPillRequest.refreshFeed({ configKey = configKey, loadTimer = loadTimer })
    end

    local var2 = if FFlagSduiSearchGuidedPills then configKey else nil
    local refresh = useCallback(func1, { searchKeyword, searchUuid, globalSessionId, var2 })

    local var4 = useIsSearchResultsPageEmpty(configKey)

    local var5 = useLocalization({ noResultsFound = "CommonUI.Controls.NoResultsFound" })

    if not searchKeyword or searchKeyword == "" then
        return nil
    end

    local createElement = React.createElement
    local var6 = SduiPageEntryPoint
    local tbl2 = {
        appPage = SearchPage,
        configKey = configKey,
        pageTimer = pageTimer,
        includeNavigationHeaderBar = false,
        refresh = refresh,
        contentTag = CompositionTags.ContentRegion.Body,
        pageTopPadding = 0,
        resolvedSlot = 0,
        onScrollDirectionChanged = 0,
        videoPlaybackContext = 0
    }

    if var4 then
        pageTopPadding = nil
    end

    tbl2.pageTopPadding = pageTopPadding
    tbl2.resolvedSlot = if FFlagSduiPageEntryPointResolvedSlot and var4 then React.createElement(EmptyState, { icon = iconsStatusOof_xlarge, text = var5.noResultsFound }) else nil

    tbl2.onScrollDirectionChanged = tbl1.onScrollDirectionChanged
    tbl2.videoPlaybackContext = if FFlagLuaAppSduiSearchResultsVideoPreview then tbl1.videoPlaybackContext else nil
    return createElement(var6, tbl2)
end)
