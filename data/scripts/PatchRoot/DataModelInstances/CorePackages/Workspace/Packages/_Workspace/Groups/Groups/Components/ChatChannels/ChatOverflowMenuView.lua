-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local Foundation = require(GroupsParent.Foundation)

local function ChatOverflowMenuView(arg1)
    if #arg1.menuItems == 0 then
        return nil
    end

    return React.createElement(Foundation.Menu, {
        items = arg1.menuItems,
        isOpen = arg1.isMenuOpen,
        onPressedOutside = arg1.onCloseMenu,
        side = Foundation.Enums.PopoverSide.Bottom,
        align = Foundation.Enums.PopoverAlign.End,
        selectionGroup = {
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop
        },
        ref = arg1.menuRef,
        LayoutOrder = arg1.LayoutOrder,
        testId = `{arg1.testId}--menu`
    }, {
        Trigger = React.createElement(Foundation.IconButton, {
            icon = Foundation.Enums.IconName.ThreeDotsHorizontal,
            variant = Foundation.Enums.ButtonVariant.Utility,
            size = Foundation.Enums.InputSize.Small,
            onActivated = arg1.onToggleMenu,
            testId = `{arg1.testId}--overflow`
        })
    })
end

return ChatOverflowMenuView
