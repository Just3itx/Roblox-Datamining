-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local FocusNavigationUtils = require(BuildExperienceParent.FocusNavigationUtils)
local InputHandlers = require(BuildExperienceParent.InputHandlers)
local React = require(BuildExperienceParent.React)
local ReactFocusNavigation = require(BuildExperienceParent.ReactFocusNavigation)

local _FundedErrorDialogView = require(script.Parent.FundedErrorDialogView)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useFundedErrorDialogViewModel(tbl2)
    local onDismiss = tbl2.onDismiss
    local eventHandlers = React.useMemo(function()
        return {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(arg1)
                    onDismiss()
                    arg1:cancel()
                end)
            }
        }
    end, { onDismiss })
    local var2 = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isAutoFocusRoot = true,
        shouldRestoreFocus = false,
        eventMap = eventMap,
        eventHandlers = eventHandlers
    })
    local retryRef, dialogRef = useDefaultFocusBehavior(var2)

    return {
        title = tbl2.title,
        description = tbl2.description,
        retryText = tbl2.retryText,
        isRetryPending = tbl2.isRetryPending,
        dialogRef = dialogRef,
        retryRef = retryRef,
        onRetry = tbl2.onRetry,
        onDismiss = onDismiss
    }
end

return useFundedErrorDialogViewModel
