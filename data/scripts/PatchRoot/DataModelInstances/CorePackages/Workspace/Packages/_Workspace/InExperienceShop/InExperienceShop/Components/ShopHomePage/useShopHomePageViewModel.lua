-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:02:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local InExperienceShopParent = InExperienceShop.Parent

local React = require(InExperienceShopParent.React)
local Signal = require(InExperienceShopParent.AppCommonLib).Signal

local CategorySection = require(InExperienceShop.Components.CategorySection)
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagEnableShopRobuxBuyTelemetry = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)
local _Types = require(InExperienceShop.Types)

local _ShopHomePageView = require(script.Parent.ShopHomePageView)

local function useShopHomePageViewModel(tbl1)
    local itemsPerRow = tbl1.itemsPerRow
    local scrollImpressionsSignal = React.useMemo(function()
        return Signal.new()
    end, {})

    local onScroll = React.useCallback(function(_)
        if scrollImpressionsSignal then
            scrollImpressionsSignal:fire()
        end
    end, { scrollImpressionsSignal })

    local renderItem = React.useCallback(function(arg1)
        local item = arg1.item
        return React.createElement(CategorySection, {
            sectionId = item.id,
            categoryType = if FFlagEnableCategoryLoggingInShop or FFlagEnableShopRobuxBuyTelemetry then item.categoryType else nil,
            stableCategoryId = if FFlagEnableCategoryLoggingInShop then item.stableCategoryId else nil,
            categoryGroup = if FFlagEnableCategoryLoggingInShop then item.categoryGroup else nil,
            categoryName = if FFlagEnableCategoryLoggingInShop then item.name else nil,
            title = item.name,
            items = item.items,
            robuxPackages = item.robuxPackages,
            featuredRobuxPackage = item.featuredRobuxPackage,
            paymentSessionId = item.paymentSessionId,
            bonusJwt = item.bonusJwt,
            itemsPerRow = itemsPerRow,
            onCategoryActivated = tbl1.onCategoryActivated,
            onItemActivated = tbl1.onItemActivated,
            isPageVisible = tbl1.Visible ~= false,
            scrollImpressionsSignal = scrollImpressionsSignal,
            LayoutOrder = arg1.index
        })
    end, {
        itemsPerRow,
        tbl1.onCategoryActivated,
        tbl1.onItemActivated,
        tbl1.Visible,
        scrollImpressionsSignal
    })

    local keyExtractor = React.useCallback(function(arg1)
        return arg1.id
    end, {})

    return {
        data = tbl1.sections,
        renderItem = renderItem,
        keyExtractor = keyExtractor,
        LayoutOrder = tbl1.LayoutOrder,
        Visible = tbl1.Visible,
        onScroll = onScroll
    }
end

return useShopHomePageViewModel
