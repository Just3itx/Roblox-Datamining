-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:52:14Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCommonParent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(SocialCommonParent.React)
local Cryo = require(SocialCommonParent.Cryo)
local FocusNavigationUtils = require(SocialCommonParent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputHandlers = require(SocialCommonParent.InputHandlers)
local _ReactFocusNavigation = require(SocialCommonParent.ReactFocusNavigation)

local Foundation = require(SocialCommonParent.Foundation)
local Menu = Foundation.Menu
local InputSize = Foundation.Enums.InputSize
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign

local uDim = UDim.new(0, 300)

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function DropdownMenu(tbl2)
    local isOpen = tbl2.isOpen
    local onClose = tbl2.onClose

    local eventHandlers = React.useMemo(function()
        local result = {}
        result[FocusNavigationEventNameEnum.NavigateBack] = {
            handler = InputHandlers.onRelease(function(arg1)
                onClose()
                arg1:cancel()
            end)
        }
        return result
    end, { onClose })

    local ref = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isFocusable = isOpen,
        isAutoFocusRoot = true,
        eventMap = eventMap,
        eventHandlers = eventHandlers
    })

    local items = React.useMemo(function()
        return Cryo.List.map(tbl2.items, function(arg1)
            local onActivated = arg1.onActivated
            if not onActivated then
                return arg1
            end
            return Cryo.Dictionary.join(arg1, {
                onActivated = function(arg2)
                    onClose()
                    onActivated(arg2)
                end
            })
        end)
    end, { tbl2.items, onClose })

    if not isOpen then
        return nil
    end

    return React.createElement(Menu, {
        isOpen = tbl2.isOpen,
        anchorRef = tbl2.anchorRef,
        width = tbl2.width or uDim,
        size = tbl2.size or InputSize.Medium,
        side = tbl2.side or PopoverSide.Bottom,
        align = tbl2.align or PopoverAlign.End,
        onPressedOutside = onClose,
        onActivated = onClose,
        ref = ref,
        items = items
    })
end

return DropdownMenu
