-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local AppPage = require(ExperienceStoreServerDrivenUiParent.RobloxAppEnums).AppPage
local DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)
local SduiCoreSystem = require(ExperienceStoreServerDrivenUiParent.SduiCoreSystem)
local UrlBuilder = require(ExperienceStoreServerDrivenUiParent.UrlBuilder).UrlBuilder
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local GameItemDetailsLegacySubscriptionCreatorMissingCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsLegacySubscriptionCreatorMissingCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)

local FFlagSduiSubscriptionCellPostPurchaseSync = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiSubscriptionCellPostPurchaseSync

local function getCreatorInfo(universeId: string)
    local var1 = DataHydration.Game.getGameInfoStore(false).getGameInfo(universeId).data(false)
    if var1 == nil or var1.creatorType == nil or var1.creatorId == nil then
        return nil
    end

    local str1 = `{var1.creatorType}_{var1.creatorId}`
    return DataHydration.Creator.getCreatorInfoStore(false).getCreatorInfo(str1).data(false)
end

local function openSubscriptionPurchasePage(arg1, arg2)
    local itemId = arg2.itemId

    local var1 = DataHydration.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo(itemId).data(false)
    if var1 == nil then
        return "Subscription isn't hydrated"
    end

    if (tonumber(var1.priceInRobux) or 0) <= 0 and (tonumber(var1.priceTier) or 0) <= 0 then
        return "Subscription price isn't hydrated"
    end
    local creatorInfo = getCreatorInfo(arg2.universeId)
    local creatorName = creatorInfo and creatorInfo.creatorName or ""

    if creatorName == "" then
        logCounter(GameItemDetailsLegacySubscriptionCreatorMissingCounter)
    end

    local iconImageAssetId = tonumber(var1.imageAssetId)
    local bool1 = var1.isSubscribed == true

    arg1.dependencies.getNavigation().push(AppPage.SubscriptionPurchase, {
        extraProps = {
            subscriptionPurchaseProductInfo = {
                name = var1.name or "",
                description = var1.description or "",
                iconImageAssetId = iconImageAssetId or 0,
                subscriptionPeriod = var1.periodType or "",
                displayPrice = var1.priceDisplay or "",
                priceInRobux = tonumber(var1.priceInRobux),
                priceTier = tonumber(var1.priceTier) or 0,
                subscriptionProviderName = creatorName,
                subscriptionProviderId = arg2.universeId,
                isForSale = true,
                subscriptionTargetKey = itemId
            },
            thumbnailString = if iconImageAssetId then `rbxthumb://type=Asset&id={iconImageAssetId}&w=420&h=420` else "",
            isSubScribed = bool1,
            isSubscribed = bool1,
            creatorName = creatorInfo and creatorInfo.creatorName,
            creatorVerified = creatorInfo and creatorInfo.isVerified,
            onPurchaseSuccess = FFlagSduiSubscriptionCellPostPurchaseSync and function()
                DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(
                    itemId,
                    {
                        id = var1.id,
                        isSubscribed = true
                    }
                )
            end or nil
        }
    })

    return nil
end

local function openLink(arg1, arg2, arg3)
    local var1 = getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.Link)
    if var1 == nil or var1.handler == nil then
        return "Link action isn't registered"
    end

    local url = if arg3.itemType == GameItemType.GamePass then UrlBuilder.game.info.pass({ passId = arg3.itemId }) else UrlBuilder.economy.info.developerProduct({ universeId = arg3.universeId, productId = arg3.itemId })

    var1.handler({
        actionType = SduiActionType.Link,
        actionParams = {
            url = url,
            onWebviewClose = function()
                refreshStoreForGameItem(arg3)
            end
        }
    }, arg2, arg1)

    return nil
end

local function navigateToLegacyGameItemPage(arg1, arg2, arg3)
    if arg3.itemType == GameItemType.Subscription then
        return (openSubscriptionPurchasePage(arg1, arg3))
    end
    return (openLink(arg1, arg2, arg3))
end

return navigateToLegacyGameItemPage
