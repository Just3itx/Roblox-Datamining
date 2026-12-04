-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local FocusNavigationUtils = require(GroupsParent.FocusNavigationUtils)
local InputHandlers = require(GroupsParent.InputHandlers)
local _ReactFocusNavigation = require(GroupsParent.ReactFocusNavigation)
local _ChatOverflowMenuView = require(script.Parent.ChatOverflowMenuView)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useChatOverflowMenuViewModel(arg1)
    local onCloseMenu = arg1.onCloseMenu
    local eventHandlers = React.useMemo(function()
        return {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(arg2)
                    onCloseMenu()
                    arg2:cancel()
                end)
            }
        }
    end, { onCloseMenu })

    local menuRef = FocusNavigationUtils.useFocusRoot({
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = arg1.isMenuOpen and #arg1.menuItems > 0,
        isAutoFocusRoot = true,
        shouldRestoreFocus = false,
        eventMap = eventMap,
        eventHandlers = eventHandlers
    })

    return {
        menuItems = arg1.menuItems,
        isMenuOpen = arg1.isMenuOpen,
        onToggleMenu = arg1.onToggleMenu,
        onCloseMenu = onCloseMenu,
        menuRef = menuRef,
        LayoutOrder = arg1.LayoutOrder,
        testId = arg1.testId
    }
end

return useChatOverflowMenuViewModel
