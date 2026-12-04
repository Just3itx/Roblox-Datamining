-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:02:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local InExperienceShopParent = InExperienceShop.Parent

local React = require(InExperienceShopParent.React)
local Foundation = require(InExperienceShopParent.Foundation)

local View = Foundation.View
local ScrollView = Foundation.ScrollView

local ItemGrid = require(InExperienceShop.Components.ItemGrid)
local _ItemRow = require(InExperienceShop.Components.ItemRow)
local RobuxTermsDisclosure = if require(InExperienceShop.Flags.FFlagShopRobuxTermsDisclosure) then require(InExperienceShop.Components.RobuxTermsDisclosure) else nil
local isSubjectToDesktopPolicies = require(InExperienceShopParent.SharedFlags).isSubjectToDesktopPolicies
local Analytics = require(InExperienceShop.Analytics)
local ShopPageType = if Analytics then Analytics.Constants.ShopPageType else nil
local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)

local _Types = require(InExperienceShop.Types)

local function CategoryPageView(tbl1)
    local bool1 = tbl1.showRobuxTermsDisclosure == true
    local isMobile = not isSubjectToDesktopPolicies()

    local var1 = useShopImpressionsDetector(
        {
            pageType = if ShopPageType then ShopPageType.Category else "",
            isPageActive = true,
            externalScrollSignal = nil
        }
    )

    local onCanvasPositionChanged = React.useCallback(function(_)
        var1.onLayoutChange()
    end, { var1.onLayoutChange })

    local createElement = React.createElement
    local var3 = View
    local tbl2 = {
        tag = "fill size-full-0",
        testId = "CategoryPageView",
        LayoutOrder = tbl1.LayoutOrder
    }
    local tbl3 = { Scroll = 0, ImpressionsDetector = 0 }
    local createElement2 = React.createElement
    local var4 = ScrollView
    local tbl4 = {
        Size = UDim2.fromScale(1, 1),
        onCanvasPositionChanged = onCanvasPositionChanged,
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = Foundation.Enums.Visibility.None
        }
    }

    local tbl5 = {
        Content = React.createElement(View, {
            tag = if bool1 then "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge" else "size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
            ref = var1.gridRef,
            onAbsoluteSizeChanged = function(_)
                var1.onLayoutChange()
            end
        }, {
            Disclosure = if bool1 and RobuxTermsDisclosure then React.createElement(RobuxTermsDisclosure, { isMobile = isMobile, LayoutOrder = 1 }) else nil,
            Grid = React.createElement(ItemGrid, {
                LayoutOrder = if bool1 then 2 else nil,
                items = tbl1.items,
                itemsPerRow = tbl1.itemsPerRow,
                sectionId = tbl1.sectionId,
                onItemActivated = tbl1.onItemActivated,
                renderTile = tbl1.renderTile,
                isFeaturedDoubleWidthRobux = tbl1.isFeaturedDoubleWidthRobux,
                gap = "gap-large",
                onGridLayoutChange = var1.onLayoutChange
            })
        })
    }

    tbl3.Scroll = createElement2(var4, tbl4, tbl5)

    tbl3.ImpressionsDetector = var1.impressionsDetector
    return createElement(var3, tbl2, tbl3)
end

return CategoryPageView
