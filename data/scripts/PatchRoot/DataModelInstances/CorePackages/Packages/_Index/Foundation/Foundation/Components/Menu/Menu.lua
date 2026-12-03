-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local BaseMenu = require(Foundation.Components.BaseMenu)
local Popover = require(Foundation.Components.Popover)
local _Types = require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local InputSize = require(Foundation.Enums.InputSize)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)

local tbl1 = {
    size = InputSize.Medium,
    side = PopoverSide.Bottom,
    align = PopoverAlign.Start,
    testId = "--foundation-menu"
}

return React.memo(React.forwardRef(function(arg1, ref) -- name: Menu
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()
    local standard = var2.Stroke.Standard

    local createElement = React.createElement
    local root = Popover.Root
    local tbl2 = {
        isOpen = var1.isOpen,
        testId = var1.testId
    }
    local tbl3 = {
        Anchor = React.createElement(
            Popover.Anchor,
            withCommonProps(var1, { anchorRef = var1.anchorRef }),
            if var1.anchorRef then nil else var1.children
        ),
        Content = 0
    }

    local createElement2 = React.createElement
    local content = Popover.Content
    local tbl4 = {
        side = {
            position = var1.side,
            offset = standard + var2.Padding.Small
        },
        align = var1.align,
        hasArrow = false,
        onPressedOutside = var1.onPressedOutside,
        backgroundStyle = var2.Color.Surface.Surface_200,
        radius = Radius.Medium,
        ref = ref,
        selection = var1.selection,
        selectionGroup = var1.selectionGroup,
        keepMounted = var1.keepMounted
    }
    local createElement3 = React.createElement
    local fragment = React.Fragment
    local var3 = nil
    local tbl5 = {
        Menu = React.createElement(BaseMenu.Root, {
            items = var1.items,
            size = var1.size,
            width = var1.width,
            maxHeight = var1.maxHeight,
            onActivated = var1.onActivated,
            onNestedLeafActivated = var1.onPressedOutside,
            radius = Radius.Medium,
            isOpen = if var1.keepMounted then var1.isOpen else nil
        })
    }
    tbl3.Content = createElement2(content, tbl4, createElement3(fragment, var3, tbl5))
    return createElement(root, tbl2, tbl3)
end))
