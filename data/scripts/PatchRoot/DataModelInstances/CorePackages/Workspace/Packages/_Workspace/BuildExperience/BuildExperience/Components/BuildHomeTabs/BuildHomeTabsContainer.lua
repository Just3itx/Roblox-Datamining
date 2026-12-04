-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local _Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local FFlagBuildExperienceFoundationTabs = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)

local BuildHomeTabsView = require(script.Parent.BuildHomeTabsView)
local _chatTypes = require(BuildExperience.Chat.chatTypes)
local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetPreviewsFilterStore = require(BuildExperience.Stores.GetPreviewsFilterStore)
local MyCreationsFilterContainer = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local PreviewsTabView = require(BuildExperience.Components.PreviewsTab.PreviewsTabView)
local useBuildHomeTabsFillBehavior = require(script.Parent.useBuildHomeTabsFillBehavior)
local useBuildHomeTabsViewModel = require(script.Parent.useBuildHomeTabsViewModel)
local usePreviewResults = require(BuildExperience.Components.PreviewsTab.usePreviewResults)
local usePreviewsTabViewModel = require(BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel)
local BuildInspirationTab = if FFlagBuildInspirationTab then require(BuildExperience.Inspiration.BuildInspirationTab) else nil
local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local options = { GamesFilter.All, GamesFilter.GroupGames, GamesFilter.SharedGames }
local defaultFilter = {
    games = GamesFilter.SharedGames
}
local function BuildHomeTabsContainer(tbl3)
    local creatorGroupsStore = tbl3.creatorGroupsStore
    local previewsFilterStore = tbl3.previewsFilterStore or GetPreviewsFilterStore()

    local filter = previewsFilterStore.useFilter()

    local var2 = useBuildHomeTabsViewModel({
        tabStore = tbl3.tabStore,
        searchQueryStore = if FFlagBuildUpdatedSearchUXForGA then nil else tbl3.searchQueryStore,
        isFocused = if FFlagBuildExperienceHomeTelemetry then tbl3.isFocused else nil
    })

    local results = usePreviewResults({
        searchStore = tbl3.searchStore,
        creatorGroupsStore = creatorGroupsStore,
        filter = filter,
        searchQueryStore = if FFlagBuildUpdatedSearchUXForGA then tbl3.searchQueryStore else nil,
        isActiveTab = if FFlagBuildUpdatedSearchUXForGA then var2.activeTab == BUILD_HOME_TAB.Previews else nil,
        isFocused = tbl3.isFocused
    })
    local tabsFillBehavior = if FFlagBuildExperienceFoundationTabs then useBuildHomeTabsFillBehavior() else nil
    local var5 = usePreviewsTabViewModel({ results = results })
    local inspirationContent = if FFlagBuildInspirationTab then React.createElement(BuildInspirationTab, {
        isActive = var2.activeTab == BUILD_HOME_TAB.Inspiration,
        onOpenChat = tbl3.onOpenChat,
        onOpenSeeMore = tbl3.onOpenInspirationSeeMore
    }) else nil
    return React.createElement(BuildHomeTabsView, {
        LayoutOrder = tbl3.LayoutOrder,
        showTabs = if FFlagBuildUpdatedSearchUXForGA then nil else var2.showTabs,
        activeTab = var2.activeTab,
        tabs = var2.tabs,
        onTabActivated = var2.onTabActivated,
        pageOffset = var2.pageOffset,
        tabOrder = var2.tabOrder,
        tabsFillBehavior = tabsFillBehavior,
        gamesContent = tbl3.gamesContent,
        inspirationContent = inspirationContent,
        previewsContent = React.createElement(PreviewsTabView, {
            rows = var5.rows,
            listStatus = var5.listStatus,
            loadError = var5.loadError,
            isLoadingMore = var5.isLoadingMore,
            failedLoadMore = var5.failedLoadMore,
            refresh = var5.refresh,
            loadMoreIfNeeded = var5.loadMoreIfNeeded,
            retryLoadMore = var5.retryLoadMore,
            emptyText = var5.emptyText,
            filterHeader = React.createElement(MyCreationsFilterContainer, {
                LayoutOrder = 0,
                filterStore = previewsFilterStore,
                creatorGroupsStore = creatorGroupsStore,
                groups = results.previewGroups,
                defaultFilter = defaultFilter,
                options = options,
                testId = "PreviewsFilterView"
            })
        })
    })
end

return BuildHomeTabsContainer
