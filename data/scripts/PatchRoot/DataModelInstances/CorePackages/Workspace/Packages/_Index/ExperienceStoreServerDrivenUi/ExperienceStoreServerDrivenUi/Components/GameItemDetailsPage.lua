-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:22:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local Foundation = require(ExperienceStoreServerDrivenUiParent.Foundation)
local _Navigation = require(ExperienceStoreServerDrivenUiParent.Navigation)
local React = require(ExperienceStoreServerDrivenUiParent.React)
local SduiSharedUtilities = require(ExperienceStoreServerDrivenUiParent.SduiSharedUtilities)
local CompositionTags = require(ExperienceStoreServerDrivenUiParent.AppComposition).CompositionTags
local FFlagSduiPageEntryUseSharedHooks = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagSduiToggleGamePassVote = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiToggleGamePassVote

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint

local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)
local _GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function getFromPropsOrNavigationParams(tbl1, str1: string) -- Luacid: Inlined by compiler; 4 call sites recovered
    return tbl1[str1] or tbl1.navigation and tbl1.navigation.getParam(str1)
end

return React.memo(function(tbl1) -- name: GameItemDetailsPage
    local itemType = getFromPropsOrNavigationParams(tbl1, "itemType")
    local itemId = getFromPropsOrNavigationParams(tbl1, "itemId")
    local universeId = getFromPropsOrNavigationParams(tbl1, "universeId")
    local configKey = if itemType then if itemId then getGameItemDetailsPageKey(itemType, itemId) else "" else ""
    local fromPropsOrNavigationParams4 = getFromPropsOrNavigationParams(tbl1, "pageTimer")

    local pageTimer = React.useMemo(function()
        return fromPropsOrNavigationParams4 or SduiLoadTimer.createLoadTimer("GameItemDetails")
    end, { configKey, fromPropsOrNavigationParams4 })

    if FFlagSduiToggleGamePassVote then
        React.useLayoutEffect(function()
            if configKey ~= "" then
                getSduiPageEntrySnackbarStore().hide(configKey)
            end
        end, { configKey })
    end

    React.useEffect(function()
        if not itemType or not itemId or not universeId then
            return
        end

        fetchGameItemDetailsPageIfNeeded({ itemType = itemType, itemId = itemId, universeId = universeId }, pageTimer)
    end, {
        itemType,
        itemId,
        universeId,
        pageTimer
    })
    React.useEffect(function()
        return function()
            if not itemType or not itemId or not universeId then
                return
            end

            refreshStoreForGameItem({ itemType = itemType, itemId = itemId, universeId = universeId })
        end
    end, { itemType, itemId, universeId })

    local refresh = React.useCallback(function()
        if not itemType or not itemId or not universeId then
            return
        end
        local loadTimer = SduiLoadTimer.createLoadTimer("GameItemDetails")
        loadTimer.start("refresh")
        fetchGameItemDetailsPageIfNeeded({ itemType = itemType, itemId = itemId, universeId = universeId }, loadTimer, true):finally(
            function()
                loadTimer.logRefreshComplete()
            end
        )
    end, { itemType, itemId, universeId })

    if itemType == nil or itemId == nil or universeId == nil then
        return nil
    end

    return React.createElement(
        Foundation.View,
        {
            tag = `col align-x-center size-full bg-surface-0 {CompositionTags.Layout.Detail}`
        },
        {
            Page = React.createElement(Foundation.View, {
                tag = "fill size-full-0",
                LayoutOrder = 1
            }, {
                EntryPoint = React.createElement(SduiPageEntryPoint, {
                    appPage = "GameItemDetails",
                    configKey = configKey,
                    identifier = if FFlagSduiPageEntryUseSharedHooks then "game_item_details_feed" else `{configKey}_game_item_details_feed`,
                    pageTimer = pageTimer,
                    includeNavigationHeaderBar = true,
                    navButtonType = "close",
                    refresh = refresh,
                    snackbarPortalLayoutOrder = 2147483647,
                    contentTag = CompositionTags.ContentRegion.Body,
                    layoutTag = CompositionTags.Layout.Detail
                })
            }),
            ActionBar = React.createElement(
                Foundation.View,
                {
                    tag = `size-full-0 auto-y {CompositionTags.ContentRegion.Body}`,
                    LayoutOrder = 2
                },
                {
                    EntryPoint = React.createElement(SduiFeatureEntryPoint, {
                        appPage = "GameItemDetails",
                        configKey = configKey,
                        identifier = "game_item_details_action_bar",
                        shouldDisplayError = false,
                        shouldDisplayLoading = false
                    })
                }
            )
        }
    )
end)
