-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:01:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Players = game:GetService("Players")

local DataHydration = require(BuildExperienceParent.DataHydration)
local React = require(BuildExperienceParent.React)
local SignalsReact = require(BuildExperienceParent.SignalsReact)

local CreatorGroups = require(BuildExperienceParent.DataHydration.CreatorGroups)
local UniverseSearch = require(BuildExperienceParent.DataHydration.UniverseSearch)

local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local _GetMyCreationsFilterStore = require(BuildExperience.Stores.GetMyCreationsFilterStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local thumbForUniverseId = require(BuildExperience.utils.thumbForUniverseId)
local useActiveTabQuery = require(BuildExperience.utils.useActiveTabQuery)
local useCursorSearchPages = require(BuildExperience.utils.useCursorSearchPages)

local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState

local tbl1 = {
    games = GamesFilter.All
}
local previewGroups = {}
local tbl3 = {}

local function toPreviewItem(arg1)
    return {
        universeId = arg1.id,
        experienceName = arg1.name or "",
        creatorName = if typeof(arg1.creatorName) == "string" and arg1.creatorName ~= "" then arg1.creatorName else nil,
        gameIcon = thumbForUniverseId(arg1.id),
        isGroupGame = arg1.creatorType == "Group"
    }
end

local function createSource(creators, search: string)
    local var1 = table.create(#creators)
    for k, creator in creators do
        var1[k] = `{creator.creatorType}:{creator.creatorTargetId}`
    end
    local str2 = table.concat(var1, ",")

    local tbl4 = { key = 0, params = 0 }
    if FFlagBuildUpdatedSearchUXForGA then
        str2 = `{search}\000{str2}`
    end

    tbl4.key = str2
    local params = {
        creators = creators,
        surface = "BuildPreview",
        isArchived = false,
        sortParam = "LastUpdated",
        sortOrder = "Desc",
        pageSize = 15,
        search = 0
    }

    if not FFlagBuildUpdatedSearchUXForGA or search == "" then
        search = nil
    end

    params.search = search
    tbl4.params = params
    return tbl4
end

local function ignorePromiseRejection() end

local function usePreviewSources(arg1, creatorTargetId: number, arg2, str1: string)
    local var1 = React.useMemo(function()
        return (arg1.getAndFetchGroups("BuildPreview"))
    end, { arg1 })

    local var2 = useSignalState(var1.data)
    local var3 = useSignalState(var1.status)

    local games = arg2.games
    local groupId = arg2.groupId

    local useMemo = React.useMemo
    local function func1()
        if var2 == nil and games ~= GamesFilter.SharedGames then
            return {
                sources = nil,
                previewGroups = previewGroups,
                status = if var3 == DataStatus.Failed then DataStatus.Failed else DataStatus.NotReady
            }
        end

        local var4 = if var2 ~= nil then var2.groups else previewGroups
        local bool1 = false
        for _, value in var4 do
            bool1 = bool1 or value.id == groupId
        end

        local sources = {}
        if games ~= GamesFilter.SharedGames then
            local tbl5 = {}
            for _, value in var4 do
                if not bool1 or games ~= GamesFilter.GroupGames or value.id == groupId then
                    table.insert(tbl5, { creatorType = "Group", creatorTargetId = value.id })
                end
            end

            if #tbl5 > 0 then
                table.insert(sources, (createSource(tbl5, if FFlagBuildUpdatedSearchUXForGA then str1 else nil)))
            end
        end

        if games ~= GamesFilter.GroupGames then
            table.insert(
                sources,
                (createSource(
                    {{ creatorType = "Team", creatorTargetId = creatorTargetId }},
                    if FFlagBuildUpdatedSearchUXForGA then str1 else nil
                ))
            )
        end

        return {
            sources = sources,
            previewGroups = var4,
            status = DataStatus.Ready
        }
    end

    local var4 = if FFlagBuildUpdatedSearchUXForGA then str1 else nil
    return (useMemo(func1, { games, groupId, var2, var3, creatorTargetId, var4 }))
end

local function usePreviewResults(tbl4)
    local searchStore = tbl4.searchStore or UniverseSearch.getUniverseSearchStore()
    local creatorGroupsStore = tbl4.creatorGroupsStore or CreatorGroups.getCreatorGroupsStore()
    local var2 = tbl4.userId or (if Players.LocalPlayer then Players.LocalPlayer.UserId else 0)
    local current = tbl4.isFocused ~= false
    local var3 = if FFlagBuildUpdatedSearchUXForGA then useActiveTabQuery(tbl4.searchQueryStore or GetSearchQueryStore(), current and tbl4.isActiveTab ~= false) else nil
    local var4 = tbl4.filter or tbl1
    local var5 = usePreviewSources(creatorGroupsStore, var2, var4, if FFlagBuildUpdatedSearchUXForGA then var3 else nil)

    local var6 = useCursorSearchPages({ searchStore = searchStore, sources = var5.sources })

    local refresh = var6.refresh
    local games = var4.games
    local var1 = React.useCallback(function()
        if games ~= GamesFilter.SharedGames then
            creatorGroupsStore.fetchGroups("BuildPreview")
        end
        return refresh()
    end, { creatorGroupsStore, games, refresh })

    local var8 = React.useRef(false)
    React.useEffect(function()
        local current2 = var8.current
        var8.current = current
        if current and not current2 then
            var1():catch(ignorePromiseRejection)
        end
    end, { current, var1 })

    local items = React.useMemo(function()
        if #var6.items == 0 then
            return tbl3
        end

        local var9 = table.create(#var6.items)
        for _, item in var6.items do
            table.insert(var9, (toPreviewItem(item)))
        end
        return var9
    end, { var6.items })

    local tbl5 = {
        items = items,
        status = if var5.sources == nil then var5.status else var6.status,
        query = 0,
        hasPreviews = 0,
        previewGroups = 0,
        isLoadingMore = 0,
        failedLoadMore = 0,
        refresh = 0,
        loadMore = 0
    }

    if not FFlagBuildUpdatedSearchUXForGA then
        var3 = nil
    end

    tbl5.query = var3
    tbl5.hasPreviews = #items > 0
    tbl5.previewGroups = var5.previewGroups
    tbl5.isLoadingMore = var6.isLoadingMore
    tbl5.failedLoadMore = var6.failedLoadMore
    tbl5.refresh = var1
    tbl5.loadMore = var6.loadMore
    return tbl5
end

return usePreviewResults
