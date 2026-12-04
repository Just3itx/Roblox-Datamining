-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:10:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local InExperienceShopParent = InExperienceShop.Parent

local React = require(InExperienceShopParent.React)
local Foundation = require(InExperienceShopParent.Foundation)
local useLocalization = require(InExperienceShopParent.Localization).Hooks.useLocalization

local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)

local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)
local FFlagAlignSideSheetWindowCloseRight = require(InExperienceShopParent.SharedFlags).FFlagAlignSideSheetWindowCloseRight

local View = Foundation.View
local FoundationText = Foundation.Text
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant

local OVERFLOW_ICON = shopOverflowConstants.OVERFLOW_ICON
local REPORT_ICON = shopOverflowConstants.REPORT_ICON
local REPORT_MENU_ITEM_ID = shopOverflowConstants.REPORT_MENU_ITEM_ID
local CONTENT_PERSONALIZATION_MENU_ITEM_ID = shopOverflowConstants.CONTENT_PERSONALIZATION_MENU_ITEM_ID
local CONTENT_PERSONALIZATION_ICON = shopOverflowConstants.CONTENT_PERSONALIZATION_ICON

local tbl1 = {
    title = "Feature.Avatar.Action.Shop",
    report = "Feature.Catalog.Action.Report",
    contentPersonalization = "Feature.InExperienceShop.Label.ContentPersonalization"
}

local function TopBar(tbl2)
    local var1 = useLocalization(tbl1)

    local items = {}
    if tbl2.isReportingEnabled then
        table.insert(items, { id = REPORT_MENU_ITEM_ID, icon = REPORT_ICON, text = var1.report })
    end

    if FFlagEnableContentPersonalizationForExperienceShop and tbl2.isContentPersonalizationEnabled then
        table.insert(
            items,
            {
                id = CONTENT_PERSONALIZATION_MENU_ITEM_ID,
                icon = CONTENT_PERSONALIZATION_ICON,
                text = var1.contentPersonalization
            }
        )
    end
    local isReportingEnabled = tbl2.isReportingEnabled
    if FFlagEnableContentPersonalizationForExperienceShop and tbl2.isContentPersonalizationEnabled then
        isReportingEnabled = true
    end

    local element = React.createElement(
        View,
        {
            tag = "auto-xy padding-top-xxsmall",
            LayoutOrder = if FFlagAlignSideSheetWindowCloseRight then 4 else 1
        },
        {
            CloseButton = React.createElement(IconButton, {
                icon = IconName.X,
                isCircular = false,
                size = InputSize.Medium,
                variant = ButtonVariant.Utility,
                onActivated = tbl2.onClose
            })
        }
    )
    local element2

    if isReportingEnabled then
        element2 = React.createElement(Menu, {
            isOpen = tbl2.isOverflowMenuOpen,
            items = items,
            size = InputSize.Medium,
            side = PopoverSide.Top,
            align = PopoverAlign.End,
            onPressedOutside = tbl2.onOverflowMenuClosed,
            onActivated = tbl2.onMenuItemActivated,
            LayoutOrder = 2,
            testId = "TopBar_OverflowMenu"
        }, {
            Trigger = React.createElement(IconButton, {
                icon = OVERFLOW_ICON,
                isCircular = false,
                size = InputSize.Medium,
                variant = ButtonVariant.Utility,
                onActivated = tbl2.onOverflowActivated,
                testId = "TopBar_OverflowButton"
            })
        })
    else
        element2 = nil
    end

    local createElement = React.createElement
    local var2 = View
    local tbl4 = {
        tag = "row flex-between align-y-center size-full-1200 padding-x-xlarge radius-medium bg-surface-0"
    }
    local tbl5 = {
        Leading = React.createElement(View, {
            tag = "row align-y-center gap-small auto-xy",
            LayoutOrder = 1
        }, {
            CloseButtonContainer = if FFlagAlignSideSheetWindowCloseRight then nil else element,
            Title = React.createElement(FoundationText, {
                tag = "size-0-1000 auto-x text-heading-small text-align-y-center content-emphasis",
                Text = var1.title,
                LayoutOrder = 2
            })
        }),
        Trailing = 0
    }

    local createElement2 = React.createElement
    local var3 = View
    local tbl6 = { tag = "row align-y-center gap-small auto-xy", LayoutOrder = 3 }

    local tbl7 = { OfferChip = 0, Overflow = 0, SearchButton = 0, CloseButtonContainer = 0 }
    local element3

    if tbl2.showOfferChip then
        element3 = React.createElement(Chip, {
            text = tbl2.offerChipText,
            leading = {
                iconName = tbl2.offerChipIcon and IconName[tbl2.offerChipIcon] or IconName.Tag,
                iconVariant = IconVariant.Filled
            },
            size = ChipSize.Small,
            variant = ChipVariant.Standard,
            onActivated = tbl2.onOfferChipActivated,
            LayoutOrder = 1,
            testId = "OfferChip"
        })
    else
        element3 = nil
    end

    tbl7.OfferChip = element3

    tbl7.Overflow = element2
    tbl7.SearchButton = React.createElement(IconButton, {
        icon = IconName.MagnifyingGlass,
        isCircular = false,
        size = InputSize.Medium,
        variant = ButtonVariant.Utility,
        onActivated = tbl2.onSearchOpen,
        LayoutOrder = 3,
        testId = "SearchButton"
    })

    if not FFlagAlignSideSheetWindowCloseRight then
        element = nil
    end

    tbl7.CloseButtonContainer = element
    tbl5.Trailing = createElement2(var3, tbl6, tbl7)
    return createElement(var2, tbl4, tbl5)
end

return TopBar
