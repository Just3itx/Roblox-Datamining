-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:21:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local AvatarExperienceInspectAndBuyParent = AvatarExperienceInspectAndBuy.Parent
local SessionService = game:GetService("SessionService")
local Foundation = require(AvatarExperienceInspectAndBuyParent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Localization = require(AvatarExperienceInspectAndBuyParent.Localization)
local AXCommon = require(AvatarExperienceInspectAndBuyParent.AXCommon)
local ItemTypeEnum = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceModel).Enums.ItemTypeEnum
local ItemCardThumbnail = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local WearTimeSelectedOptionInList = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceTimedOptions).WearTimeSelectedOptionInList
local useLocalization = Localization.Hooks.useLocalization
local React = require(AvatarExperienceInspectAndBuyParent.React)
local useConvertedItemData = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local useRobloxPlusUpsell = require(AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell)
local getAppFeaturePolicies = require(AvatarExperienceInspectAndBuyParent.UniversalAppPolicy).getAppFeaturePolicies
local _Types = require(AvatarExperienceInspectAndBuy.Types)
local Constants = require(AvatarExperienceInspectAndBuy.Constants)
local AssetLocalizationKeys = Constants.AssetLocalizationKeys
local BundleLocalizationKeys = Constants.BundleLocalizationKeys
local PriceStatusLocalizationKeys = Constants.PriceStatusLocalizationKeys
local AvatarExperienceAnalytics = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local _ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local RetrievalStatus = require(AvatarExperienceInspectAndBuyParent.Http).Enum.RetrievalStatus
local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local getCatalogCardItemType = require(AvatarExperienceInspectAndBuy.Utils.getCatalogCardItemType)
local getPriceLineContent = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local getPriceInRobux = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils).getPriceInRobux
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local Cryo = require(AvatarExperienceInspectAndBuyParent.Cryo)
local useSignalState = require(AvatarExperienceInspectAndBuyParent.SignalsReact).useSignalState
local useItemSelectionStore = require(AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext).useItemSelectionStore

local FFlagAXMarketplaceLicensingItemCards = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceFlags).FFlagAXMarketplaceLicensingItemCards
local FFlagAXIaBPlusExclusiveUpsell = require(AvatarExperienceInspectAndBuyParent.AvatarExperienceFlags).FFlagAXIaBPlusExclusiveUpsell

local CatalogItemCardStatusIconTypeEnum = AXCommon.Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

return function(arg1, layoutOrder: number, arg2, callback: (...any) -> (...any), num1: number)
    local var1 = useTokens()
    local var2, var3 = useConvertedItemData(arg1)
    local var4 = if arg1.itemType == ItemTypeEnum.Bundle then BundleLocalizationKeys else AssetLocalizationKeys
    local var5 = Cryo.Dictionary.join(
        var4,
        PriceStatusLocalizationKeys,
        FFlagAXIaBPlusExclusiveUpsell and {
            exclusiveWithPlus = "Feature.Avatar.BackgroundGeneration.Label.ExclusiveWithPlus"
        }
            or {}
    )
    local var6 = useLocalization(var5)
    local var7 = if FFlagAXIaBPlusExclusiveUpsell then useRobloxPlusUpsell(var2) else nil
    local var8 = useItemSelectionStore()
    local var9 = useSignalState(var8.getItemData(arg1.id))

    local isOwned = React.useMemo(function(): boolean
        return getPriceStatus(var2) == PriceStatus.Owned
    end, { var2 })

    React.useEffect(function()
        if not (var2 and var2.timedOptions) then
            return
        end

        local price = getPriceInRobux(var2, getPriceStatus(var2)) or 0
        local timedOptions = table.clone(var2.timedOptions)
        table.insert(timedOptions, { days = 0, price = price, selected = true })

        var8.setItemData(arg1.id, { timedOptions = timedOptions })
    end, { var2, arg1.id, var8 })

    local onTimedOptionPriceChanged = React.useCallback(function(price: number, days: number?)
        if not (var9 and var9.timedOptions) then
            return
        end

        local timedOptions = {}
        for _, timedOption in var9.timedOptions do
            table.insert(timedOptions, {
                days = timedOption.days,
                price = timedOption.price,
                selected = timedOption.price == price and (days == nil or timedOption.days == days)
            })
        end

        var8.setItemData(arg1.id, { timedOptions = timedOptions })
    end, { arg1.id, var9, var8 })

    local timedOptions = if var9 then var9.timedOptions or nil else nil

    local selectedTimedOptionPrice = React.useMemo(function()
        if not timedOptions then
            return nil
        end
        for _, timedOption in timedOptions do
            if timedOption.selected then
                return timedOption.price
            end
        end
        return nil
    end, { timedOptions })

    if not var2 then
        return {}
    end

    local url = getItemThumbnailUrl(arg1)
    local itemSubType = var6[var2.itemSubType]
    local itemType = getCatalogCardItemType(var2.itemRestrictions)
    local itemStatus = if var2.timedOptions then not isOwned and {
        type = "icon",
        iconType = CatalogItemCardStatusIconTypeEnum.Durable
    } or nil else nil
    local priceLineContent

    if FFlagAXIaBPlusExclusiveUpsell
        and var3 == RetrievalStatus.Done
        and var2.isPlusExclusive
        and not (isOwned or getAppFeaturePolicies().getDisableBlackbirdEntrypoints())
    then
        priceLineContent = {{
            type = "text",
            text = var6.exclusiveWithPlus,
            icon = Foundation.Enums.IconName.RobloxPlus
        }}
    elseif var3 == RetrievalStatus.Done then
        priceLineContent = getPriceLineContent(var2, var1, var6)
    else
        priceLineContent = nil
    end

    local element

    if var7 then
        element = React.createElement(Foundation.Button, {
            testId = `--economy-avatar-experience-button-item-row-get-roblox-plus-{arg2}-{arg1.itemType}-{arg1.id}`,
            text = var7.text,
            size = Foundation.Enums.InputSize.Small,
            variant = Foundation.Enums.ButtonVariant.Standard,
            onActivated = var7.onActivated
        })
    else
        element = nil
    end

    local creator = var2.creator and {
        name = var2.creator.creatorName or "",
        verified = var2.creator.creatorHasVerifiedBadge
    } or nil

    local ref = React.useRef(nil)
    React.useEffect(function()
        addUnifiedEventLogging(ref, {
            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
            surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY,
            elementName = "CLICK_INSPECTBUY_ITEM_" .. arg1.id
        }, {
            sessionTagName = SessionService:GetSessionTag("level2a")
        })
    end, { arg1.id })

    local onActivated = React.useCallback(function()
        callback(arg1)
    end, { callback, arg1 })

    return {
        title = var2.name,
        presentationSlot = React.createElement(ItemCardThumbnail, { url = url }),
        itemSubType = itemSubType,
        itemType = itemType,
        creator = creator,
        itemLicensingInfo = if FFlagAXMarketplaceLicensingItemCards then var2.itemLicensingInfo else nil,
        priceLineContent = priceLineContent,
        LayoutOrder = layoutOrder,
        Size = UDim2.fromOffset(num1, 0),
        headerSize = UDim2.fromOffset(num1, num1),
        footerAutomaticSize = Enum.AutomaticSize.XY,
        AutomaticSize = Enum.AutomaticSize.XY,
        onActivated = onActivated,
        ref = ref,
        itemStatus = itemStatus,
        isOwned = isOwned,
        timedOptions = timedOptions,
        onTimedOptionPriceChanged = onTimedOptionPriceChanged,
        selectedTimedOptionPrice = selectedTimedOptionPrice,
        wearTimeSelectedOptionInList = WearTimeSelectedOptionInList,
        actionButton = element
    }
end
