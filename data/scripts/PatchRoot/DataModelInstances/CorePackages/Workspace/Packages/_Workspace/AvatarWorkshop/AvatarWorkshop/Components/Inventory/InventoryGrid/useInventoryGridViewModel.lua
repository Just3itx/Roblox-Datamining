-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local React = require(AvatarWorkshopParent.React)
local Foundation = require(AvatarWorkshopParent.Foundation)
local SignalsReact = require(AvatarWorkshopParent.SignalsReact)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
local _InventoryGridTypes = require(script.Parent.InventoryGridTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function doNothing() end

local function useInventoryGridViewModel(tbl1)
    local pageData = tbl1.pageData
    local var1 = useTokens()

    local inventoryPageStore = getInventoryPageStore(pageData)
    local var2 = useSignalState(getUiStateStore)
    local var3 = useSignalState(getAvatarStateStore)
    local var4 = useSignalState(inventoryPageStore.getEntries)
    local var5 = useSignalState(inventoryPageStore.getIsFetching)
    local var6 = useSignalState(inventoryPageStore.getDidInitialFetch)
    local var7 = useSignalState(inventoryPageStore.getHasFetchError)
    local var8 = useSignalState(inventoryPageStore.getLastPageReached)
    local lastMeasuredGridWidth = useSignalState(var2.getLastMeasuredGridWidth)
    local var10 = useSignalState(var3.getEquippedAssetIds)
    local var11 = useSignalState(var3.getAvatarState)

    local fetchNextPage = inventoryPageStore.fetchNextPage

    local bool1 = #var4 > 0
    React.useEffect(function()
        if not (bool1 or var5 or var7 or var8) then
            fetchNextPage()
        end
    end, {
        bool1,
        var5,
        var7,
        var8,
        fetchNextPage
    })
    local items = React.useMemo(function()
        local var12 = table.create(#var4)

        for _, value in var4 do
            local itemId = value.itemId
            local item = inventoryPageStore.getItem(value)

            local bool2 = false
            local func1 = doNothing

            if value.itemType == "Outfit" then
                local outfitDetail = if item then item.outfitDetail else nil

                if item and outfitDetail then
                    local outfitKind = getOutfitKind(item.itemCategory.itemSubType, outfitDetail)
                    if var11 == nil then
                        bool2 = false
                    else
                        bool2 = isWearingOutfit(getOutfitAvatarState(itemId, outfitDetail), outfitKind, var11)
                    end

                    func1 = function()
                        var3.toggleOutfit(outfitDetail, outfitKind)
                    end
                end
            else
                local var13 = tonumber(itemId)
                local var14 = if item then assetTypeFromId[item.itemCategory.itemSubType] else nil

                if var13 and var14 then
                    bool2 = var10[var13] == true
                    func1 = function()
                        var3.toggleAsset(var13, var14)
                    end
                end
            end

            table.insert(var12, {
                id = itemId,
                image = if value.itemType == "Outfit" then getRbxThumb(ThumbnailType.Outfit, itemId, ThumbnailSize.Medium) else getRbxThumb(ThumbnailType.Asset, itemId, ThumbnailSize.Medium),
                isSelected = bool2,
                onActivated = func1
            })
        end

        return var12
    end, {
        var4,
        inventoryPageStore,
        var3,
        var10,
        var11
    })
    local bool2 = #items > 0

    return {
        items = items,
        isLoadingInitialPage = var5 and not bool2,
        isLoadingNextPage = var5 and bool2,
        isEmpty = var6 and var8 and not var5 and not (var7 or bool2),
        hasFetchError = var7 and not bool2,
        hasNextPageError = var7 and bool2,
        fallbackNumColumns = 5,
        minItemWidth = var1.Size.Size_2000,
        minColumns = 3,
        lastMeasuredGridWidth = lastMeasuredGridWidth,
        onGridWidthChanged = var2.setLastMeasuredGridWidth,
        rowGap = var1.Gap.Medium,
        columnGap = var1.Gap.Medium,
        contentPaddingY = var1.Padding.Large,
        onEndReached = if var7 then nil else fetchNextPage,
        onRetry = fetchNextPage
    }
end

return useInventoryGridViewModel
