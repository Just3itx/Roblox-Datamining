-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:21:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local IAPExperienceParent = script:FindFirstAncestor("IAPExperience").Parent

local React = require(IAPExperienceParent.React)
local Foundation = require(IAPExperienceParent.Foundation)
local BuilderIcons = require(IAPExperienceParent.BuilderIcons)

local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

local function ManageRecommendationsMenuView(tbl1)
    local items = {{
        id = "manage-recommendations",
        icon = BuilderIcons.Icon.Gear,
        text = tbl1.label,
        onActivated = tbl1.onItemActivated
    }}

    return React.createElement(Menu, {
        align = PopoverAlign.End,
        items = items,
        isOpen = tbl1.isOpen,
        onPressedOutside = tbl1.onDismiss,
        side = PopoverSide.Bottom,
        size = InputSize.Medium,
        testId = "ManageRecommendationsMenuView"
    }, {
        Anchor = React.createElement(IconButton, {
            icon = BuilderIcons.Icon.ThreeDotsHorizontal,
            size = InputSize.Small,
            variant = ButtonVariant.Utility,
            onActivated = tbl1.onTriggerActivated,
            testId = "ManageRecommendationsMenuView-trigger",
            ref = tbl1.triggerRef
        })
    })
end

return ManageRecommendationsMenuView
