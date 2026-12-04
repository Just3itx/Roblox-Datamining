-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:11:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local VirtualEventsParent = script:FindFirstAncestor("VirtualEvents").Parent

local React = require(VirtualEventsParent.React)
local FocusNavigationUtils = require(VirtualEventsParent.FocusNavigationUtils)
local InputHandlers = require(VirtualEventsParent.InputHandlers)
local _ReactFocusNavigation = require(VirtualEventsParent.ReactFocusNavigation)

local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useEventDetailsSheetFocusNavigation(callback: (...any) -> (...any), isFocusable: boolean)
    local eventHandlers = React.useMemo(function()
        return {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(arg1)
                    callback()
                    arg1:cancel()
                end)
            }
        }
    end, { callback })

    return useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = eventMap,
        eventHandlers = eventHandlers,
        isFocusable = isFocusable
    })
end

return useEventDetailsSheetFocusNavigation
