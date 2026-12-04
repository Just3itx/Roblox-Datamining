-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)
local ReactRoblox = require(BuildExperienceParent.ReactRoblox)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local ChatActionsRow = require(BuildExperience.Components.Chat.ChatActionsRow)
local TextArea = require(BuildExperience.FoundationFork.TextArea)

local FFlagBuildExperienceInExperienceEntryTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local getInExperienceEventIds = require(BuildExperience.Telemetry.getInExperienceEventIds)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local useHardwareInsets = require(script.Parent.useHardwareInsets)

local View = Foundation.View

local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useOverlay = Foundation.Hooks.useOverlay
local useTokens = Foundation.Hooks.useTokens

local function noop() end

local function ChatSheetLauncher(tbl1)
    local var1 = useLocalization({ composerPlaceholder = LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER })

    local var2 = useTokens()
    local var3 = useOverlay()
    local bottom = useHardwareInsets(var3).bottom
    local small = var2.Margin.Small

    local onActivated = if FFlagBuildExperienceInExperienceEntryTelemetry then React.useCallback(function()
        sendBuildExperienceEvent(
            "CHAT_OPEN",
            getInExperienceEventIds(),
            { context = "chat_sheet_launcher", isInExperience = "true" }
        )

        tbl1.onActivated()
    end, { tbl1.onActivated }) else nil

    local element = React.createElement(View, {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 0),
        tag = "size-full-0 auto-y"
    }, {
        Background = React.createElement(View, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, bottom),
            Size = UDim2.new(1, 0, 1, bottom),
            tag = "bg-surface-100",
            ZIndex = 0,
            selection = { Selectable = false }
        }),
        Content = React.createElement(View, {
            ZIndex = 1,
            tag = "col size-full-0 auto-y",
            padding = {
                top = UDim.new(0, small),
                left = UDim.new(0, small),
                right = UDim.new(0, small),
                bottom = UDim.new(0, small + bottom)
            },
            selection = { Selectable = false }
        }, {
            Composer = React.createElement(TextArea, {
                text = "",
                onChanged = noop,
                label = "",
                placeholder = tbl1.placeholder or var1.composerPlaceholder,
                width = UDim.new(1, 0),
                size = InputSize.Large,
                maxLines = 5,
                isDisabled = true,
                testId = "--chat-sheet-launcher-composer",
                trailingElement = React.createElement(View, {
                    tag = "auto-xy padding-x-xsmall padding-y-small"
                }, {
                    Actions = React.createElement(
                        ChatActionsRow,
                        {
                            isAssistantResponding = false,
                            isComposerEmpty = true,
                            onSend = noop,
                            onStop = noop
                        }
                    )
                })
            })
        }),
        TapTarget = React.createElement(View, {
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ZIndex = 2,
            onActivated = onActivated or tbl1.onActivated,
            testId = tbl1.testId or "chat-sheet-launcher",
            selection = { Selectable = false },
            stateLayer = {
                affordance = StateLayerAffordance.None
            }
        })
    })

    if var3 == nil then
        return element
    end

    return ReactRoblox.createPortal(element, var3)
end

return ChatSheetLauncher
