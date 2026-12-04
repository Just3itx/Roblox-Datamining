-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:02:12Z
-- Luau bytecode version: 14 | Luau type version: 3
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local UnifiedEventEnums = require(AvatarExperienceAnalytics.Parent.UnifiedEventEnums)

return {
    MarketplaceUnifiedAction = UnifiedEventEnums.MarketplaceUnifiedAction,
    MarketplaceUnifiedActionNumbers = UnifiedEventEnums.MarketplaceUnifiedActionNumbers,
    MarketplaceUnifiedItemType = UnifiedEventEnums.MarketplaceUnifiedItemType,
    MarketplaceLookType = UnifiedEventEnums.MarketplaceLookType,
    MarketplaceTimedOption = UnifiedEventEnums.MarketplaceTimedOption,
    Sort = UnifiedEventEnums.MarketplaceSorts,
    FiltersSalesType = UnifiedEventEnums.MarketplaceFiltersSalesType,
    FiltersCreators = UnifiedEventEnums.MarketplaceFiltersCreators,
    FiltersPrice = UnifiedEventEnums.MarketplaceFiltersPrice,
    FiltersUnavailableItems = UnifiedEventEnums.MarketplaceFiltersUnavailableItems,
    WidgetUiTreatment = UnifiedEventEnums.WidgetUiTreatment
}
