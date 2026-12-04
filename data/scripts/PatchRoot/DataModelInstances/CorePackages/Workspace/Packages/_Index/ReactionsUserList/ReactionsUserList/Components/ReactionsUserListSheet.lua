-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:32:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ReactionsUserList = script:FindFirstAncestor("ReactionsUserList")
local ReactionsUserListParent = ReactionsUserList.Parent

local FocusNavigationUtils = require(ReactionsUserListParent.FocusNavigationUtils)
local Foundation = require(ReactionsUserListParent.Foundation)
local InputHandlers = require(ReactionsUserListParent.InputHandlers)
local React = require(ReactionsUserListParent.React)
local ReactFocusNavigation = require(ReactionsUserListParent.ReactFocusNavigation)

local ReactionsUserList2 = require(ReactionsUserList.Components.ReactionsUserList)

local Sheet = Foundation.Sheet
local FoundationText = Foundation.Text
local View = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function ReactionsUserListSheet(arg1)
    local sheetRef = React.useRef(nil)

    local eventHandlers = React.useMemo(function()
        return {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(arg2)
                    if sheetRef.current then
                        sheetRef.current.close()
                    end
                    arg2:cancel()
                end)
            }
        }
    end, {})

    local var3 = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isAutoFocusRoot = true,
        shouldRestoreFocus = false,
        eventMap = eventMap,
        eventHandlers = eventHandlers
    })
    local ref, var1 = useDefaultFocusBehavior(var3)

    return React.createElement(
        Sheet.Root,
        {
            isOpen = arg1.isOpen,
            onClose = arg1.onClose,
            preferCenterSheet = true,
            sheetRef = sheetRef,
            ref = var1
        },
        {
            Header = React.createElement(Sheet.Header, { hasCloseAffordance = true }, {
                Title = React.createElement(FoundationText, { Text = arg1.title, tag = "auto-xy text-heading-small content-emphasis" })
            }),
            Content = React.createElement(Sheet.Content, nil, {
                DefaultFocus = React.createElement(View, { tag = "size-full-0 auto-y", ref = ref }, {
                    UserList = React.createElement(ReactionsUserList2, {
                        userReactions = arg1.userReactions,
                        localUserId = arg1.localUserId,
                        tapToRemoveText = arg1.tapToRemoveText,
                        onRemoveReaction = arg1.onRemoveReaction,
                        onUserSelected = arg1.onUserSelected,
                        isScrollEnabled = arg1.isScrollEnabled,
                        layoutOrder = arg1.layoutOrder
                    })
                })
            })
        }
    )
end
return ReactionsUserListSheet
