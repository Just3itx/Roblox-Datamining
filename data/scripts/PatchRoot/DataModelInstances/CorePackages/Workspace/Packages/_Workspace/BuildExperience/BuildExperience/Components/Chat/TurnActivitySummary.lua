-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(BuildExperienceParent.Localization).LocalizationRoactContext

local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local _chatTypes = require(BuildExperience.Chat.chatTypes)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue
local useStallState = activityLabelHelpers.useStallState

local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local FoundationText = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local tbl1 = {}

local function createThinkingGradient(arg1, enabled: boolean)
    return React.createElement("UIGradient", {
        Enabled = enabled,
        Transparency = NumberSequence.new(
            { NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.55) }
        ),
        Offset = arg1:map(function(num1: number): Vector2
            return Vector2.new(
                num1 * chatConstants.THINKING_GRADIENT_ANIMATION_SPEED % chatConstants.THINKING_GRADIENT_OFFSET - chatConstants.THINKING_GRADIENT_OFFSET / 2,
                0
            )
        end)
    })
end

local function createActivityText(text: string, layoutOrder: number)
    return React.createElement(FoundationText, {
        LayoutOrder = layoutOrder,
        Text = text,
        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted"
    })
end

local function createActivitySummaryActionText(text, layoutOrder: number, arg1, enabled: boolean)
    return React.createElement(FoundationText, {
        LayoutOrder = layoutOrder,
        Text = text,
        Size = UDim2.new(1, 0, 0, 0),
        tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-muted"
    }, {
        ThinkingGradient = createThinkingGradient(arg1, enabled)
    })
end

local function getActivitySummaryActionText(str1: string, bool1: boolean, str2: string, str3: string, arg1, tbl2, arg2, arg3, str4: string?) -- Luacid: unused: defined but never referenced
    if not bool1 then
        return str1
    end

    return arg1:map(function(startedAt: number)
        if not tbl2.isThinking then
            return str2
        end
        if tbl2.startedAt == nil then
            tbl2.startedAt = startedAt
        end
        local num1 = math.max(0, startedAt - tbl2.startedAt)
        if FFlagBuildExperiencePromptStallMessage and arg3 ~= nil and str4 ~= nil then
            local lastProgressAt = arg3.lastProgressAt or startedAt
            arg3.lastProgressAt = lastProgressAt

            if startedAt - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
                return str4
            end
        end

        local assistantStatusSwapIntervalSeconds = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
        local str5 = str2
        if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= num1 then
            str5 = arg2:Format(LocalizationStrings.CHAT_THINKING_SECONDS, { SECONDS = math.max(0, math.floor(num1)) })
        end

        return if math.floor(num1 / assistantStatusSwapIntervalSeconds) % 2 == 0 then str5 else str3
    end)
end

local function TurnActivitySummary(tbl2)
    local segment = tbl2.segment
    local actionCount = segment.actionCount
    local var1 = useLocalization({
        assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
        assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
        assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
        assistantTakingLonger = if FFlagBuildExperiencePromptStallMessage then LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER else nil,
        questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER,
        questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE,
        questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE,
        taskCount = if actionCount == nil then nil else actionCount > 1 and {
            LocalizationStrings.CHAT_TASKS_COMPLETED,
            NUM_COMPLETED_TASKS = actionCount
        } or nil,
        tool = LocalizationStrings.CHAT_TOOL
    })
    local var2 = React.useContext(LocalizationRoactContext)
    local var3 = useReactiveValue(segment.label or "")

    local var4 = useReactiveValue(segment.activityItems or tbl1)

    local assistantLoading = var1.assistantLoading
    local assistantStillWorking = var1.assistantStillWorking
    local tbl3 = {
        [LocalizationStrings.CHAT_ASSIGNING_TASKS] = var1.assigningTasks,
        [LocalizationStrings.CHAT_ASSISTANT_LOADING] = assistantLoading,
        [LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = var1.questionComposerAnswer,
        [LocalizationStrings.CHAT_QUESTION_MULTIPLE] = var1.questionMultiple,
        [LocalizationStrings.CHAT_QUESTION_SINGLE] = var1.questionSingle
    }
    local var5 = if actionCount ~= nil and actionCount > 1 and segment.summaryToolActivity == nil then var1.taskCount else localizeActivityLabel(var3, segment.summaryToolActivity, tbl3, var1.tool, var2)

    local function func1(arg1, layoutOrder: number)
        if arg1.kind ~= "tool_call" then
            return nil
        end
        local var6 = localizeActivityLabel(LocalizationStrings.CHAT_TOOL, arg1, tbl3, var1.tool, var2)

        return createActivityText(var6, layoutOrder)
    end
    local var6 = useReactiveValue(segment.isLoading or false)
    local var7, var8 = React.useState(false)
    local var9, var10 = React.useBinding(0)
    local var11 = React.useRef(nil)
    local var12 = nil
    local var13 = nil
    if FFlagBuildExperienceChatAccordionScrollAnchor then
        var12 = React.useRef(nil)
        var13 = React.useContext(ChatScrollAnchorContext)
    end
    local var14 = React.useRef({ isThinking = false, startedAt = nil })

    local var15 = Foundation.Hooks.useTokens()

    local isThinking = var3 == chatConstants.ASSISTANT_LOADING_TEXT
    local current = var14.current
    if current.isThinking ~= isThinking then
        current.isThinking = isThinking
        current.startedAt = nil
    end

    local var16 = if FFlagBuildExperiencePromptStallMessage then useStallState(segment, var3, #var4) else nil

    local var17 = React.useCallback(function()
        if FFlagBuildExperienceChatAccordionScrollAnchor and var13 ~= nil and var12 ~= nil then
            var13(var12.current)
        end
        var8(function(bool2: boolean): boolean
            return not bool2
        end)
    end, { var13 })

    local var18 = React.useCallback(function(current2)
        if current2 == nil then
            return
        end

        task.defer(function()
            if var11.current ~= current2 then
                return
            end

            local y = math.max(0, current2.AbsoluteCanvasSize.Y - current2.AbsoluteWindowSize.Y)
            current2.CanvasPosition = Vector2.new(0, y)
        end)
    end, {})

    local scrollingFrameRef = React.useCallback(function(current2)
        var11.current = current2
        if current2 then
            var18(current2)
        end
    end, { var18 })

    local onAbsoluteCanvasSizeChanged = React.useCallback(function(arg1)
        var10(arg1.AbsoluteCanvasSize.Y)
        var18(arg1)
    end, { var10, var18 })

    local onAbsoluteWindowSizeChanged = React.useCallback(function(arg1)
        var18(arg1)
    end, { var18 })

    React.useEffect(function()
        var18(var11.current)
        return function() end
    end, { var18, var4 })

    local tbl4 = {}
    local num1 = 0
    for value, value2 in var4 do
        local var22 = func1(value2, value)
        if var22 ~= nil then
            tbl4[`Tool{value}`] = var22
            num1 += 1
        end
    end

    local bool2 = next(tbl4) ~= nil
    local bool3 = num1 > 1
    local element

    if var6 then
        local createElement = React.createElement
        local var22 = View
        local tbl5 = { LayoutOrder = 2, tag = "col fill gap-xxsmall auto-y" }

        local tbl6 = { CurrentAction = 0 }
        local func2 = createActivitySummaryActionText

        local clockBinding = tbl2.clockBinding
        local assistantTakingLonger = if FFlagBuildExperiencePromptStallMessage and segment.isWaitingForLocalTool ~= true then var1.assistantTakingLonger else nil

        if isThinking then
            var5 = clockBinding:map(function(startedAt: number)
                if not current.isThinking then
                    return assistantLoading
                end
                if current.startedAt == nil then
                    current.startedAt = startedAt
                end
                local num2 = math.max(0, startedAt - current.startedAt)
                if FFlagBuildExperiencePromptStallMessage and var16 ~= nil and assistantTakingLonger ~= nil then
                    local lastProgressAt = var16.lastProgressAt or startedAt
                    var16.lastProgressAt = lastProgressAt

                    if startedAt - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
                        return assistantTakingLonger
                    end
                end

                local assistantStatusSwapIntervalSeconds = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
                local var23 = assistantLoading
                if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= num2 then
                    var23 = var2:Format(LocalizationStrings.CHAT_THINKING_SECONDS, { SECONDS = math.max(0, math.floor(num2)) })
                end

                return if math.floor(num2 / assistantStatusSwapIntervalSeconds) % 2 == 0 then var23 else assistantStillWorking
            end)
        end

        tbl6.CurrentAction = func2(var5, 1, tbl2.clockBinding, segment.isWaitingForLocalTool ~= true)
        element = createElement(var22, tbl5, tbl6)
    else
        element = React.createElement(
            FoundationText,
            {
                LayoutOrder = 2,
                Text = var5,
                tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
            }
        )
    end
    local createElement = React.createElement
    local var22 = View
    local tbl5 = {
        LayoutOrder = tbl2.LayoutOrder,
        tag = "col gap-xsmall size-full-0 auto-y",
        testId = "TurnActivitySummary"
    }

    local tbl6 = { ActivitySummary = 0, ActivityHistory = 0 }
    local createElement2 = React.createElement
    local var23 = View
    local tbl7 = {
        LayoutOrder = 1,
        ref = var12,
        onActivated = 0,
        stateLayer = 0,
        tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
        testId = "TurnActivitySummary.Summary"
    }

    if not bool3 then
        var17 = nil
    end

    tbl7.onActivated = var17
    tbl7.stateLayer = {
        affordance = StateLayerAffordance.None
    }

    local tbl8 = {
        Chevron = if bool3 then React.createElement(Icon, {
            LayoutOrder = 1,
            name = if var7 then IconName.ChevronLargeDown else IconName.ChevronLargeRight,
            size = IconSize.XSmall,
            style = var15.Color.Content.Muted,
            testId = "TurnActivitySummary.Chevron"
        }) else nil,
        Label = element
    }
    tbl6.ActivitySummary = createElement2(var23, tbl7, tbl8)
    local element3

    if var7 and bool2 and bool3 then
        element3 = React.createElement(
            ScrollView,
            {
                LayoutOrder = 2,
                Size = var9:map(function(num2: number): UDim2
                    return UDim2.new(1, 0, 0, math.clamp(num2, 24, 220))
                end),
                scrollingFrameRef = scrollingFrameRef,
                onAbsoluteCanvasSizeChanged = onAbsoluteCanvasSizeChanged,
                onAbsoluteWindowSizeChanged = onAbsoluteWindowSizeChanged,
                tag = "size-full-0 clip",
                testId = "TurnActivitySummary.ActivityHistory",
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y
                }
            },
            {
                ActivityColumn = React.createElement(View, { tag = "col gap-xsmall size-full-0 auto-y padding-left-large" }, tbl4)
            }
        )
    else
        element3 = nil
    end

    tbl6.ActivityHistory = element3
    return createElement(var22, tbl5, tbl6)
end

return TurnActivitySummary
