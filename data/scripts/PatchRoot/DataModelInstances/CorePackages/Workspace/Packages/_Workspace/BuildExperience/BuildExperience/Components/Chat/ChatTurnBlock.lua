-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local Localization = require(BuildExperienceParent.Localization)
local Markdown = require(BuildExperienceParent.Markdown)
local React = require(BuildExperienceParent.React)
local SignalsReact = require(BuildExperienceParent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local ChatCardEmphasisPositionProvider = require(script.Parent.ChatCardEmphasis.ChatCardEmphasisPositionProvider)
local FFlagBuildExperienceChatCardEmphasis = require(BuildExperience.Flags.FFlagBuildExperienceChatCardEmphasis)
local _chatTypes = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceAnswerForm = require(BuildExperience.Flags.FFlagBuildExperienceAnswerForm)
local AnswersCardContainer = if FFlagBuildExperienceAnswerForm then require(script.Parent.AnswersCardContainer) else nil
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local var1 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkTelemetry
local TurnStepListContainer = if FFlagBuildExperienceStepList then require(script.Parent.TurnStepListContainer) else nil
local TurnWorkHeaderContainer = if FFlagBuildExperienceStepList then require(script.Parent.TurnWorkHeaderContainer) else nil
local TurnStepCounter = if var1 then require(script.Parent.TurnStepCounter) else nil
local useTurnWorkTelemetry = if var1 then require(script.Parent.useTurnWorkTelemetry) else nil
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local turnProjection = require(BuildExperience.Chat.turnProjection)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)

local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildEventsUpdate1 = require(BuildExperience.Flags.FFlagBuildEventsUpdate1)

local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local reportTurnActivityGap = require(BuildExperience.Telemetry.reportTurnActivityGap)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)
local AgentPlanCard = require(BuildExperience.Components.AgentCard.AgentPlanCard)
local AgentDevProductCard = if FFlagBuildExperienceManageDevProduct then require(BuildExperience.Components.AgentCard.AgentDevProductCard) else nil
local AnswerStack = require(BuildExperience.Components.AnswerStack.AnswerStack)
local OptionSelector = require(BuildExperience.Components.AnswerStack.OptionSelector)
local AgentTurnFeedback = require(script.Parent.AgentTurnFeedback)
local ChatUserMessage = require(script.Parent.ChatUserMessage)
local PlaytestCompletedCard = require(script.Parent.PlaytestCompletedCard)
local useIsPlaceVersionLive = if FFlagBuildExperiencePlaytestCardPublishCta then require(script.Parent.useIsPlaceVersionLive) else nil
local AdUpsellCard = if FFlagBuildAgentAdCampaignCard then require(BuildExperience.Components.Ads.AdUpsellCard) else nil
local AdCampaignIsActiveCard = if FFlagBuildAgentAdCampaignCard then require(BuildExperience.Components.Ads.AdCampaignIsActiveCard) else nil
local useAgentAdCampaignTurnCards = if FFlagBuildAgentAdCampaignCard then require(script.Parent.useAgentAdCampaignTurnCards) else nil
local TurnActivitySummary = require(script.Parent.TurnActivitySummary)

local Icon = Foundation.Icon
local FoundationText = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local MarkdownViewer = Markdown.Components.MarkdownViewer

local tbl1 = {}
local tbl2 = {}
local tbl3 = {
    onAnswerSelectedByToolCallId = {},
    onAnswerConfirmedByToolCallId = {},
    onPlanAcceptedByToolCallId = {},
    onDevProductApprovedByToolCallId = {},
    onDevProductRejectedByToolCallId = {}
}

local function constantSource(): number
    return 0
end

local function useReactiveValue(arg1)
    local var2 = React.useCallback(function(arg2)
        if typeof(arg1) == "function" then
            return (arg1(arg2))
        end
        if typeof(arg2) == "function" then
            arg2(constantSource)
        end
        return arg1
    end, { arg1 })

    return (SignalsReact.useSignalState(var2))
end

local function useIsChatReadOnly(): boolean -- Luacid: Inlined by compiler; 3 call sites recovered
    if not FFlagBuildCheckGamePermissions then
        return false
    end

    local var2 = React.useContext(ChatPermissionsContext)
    return not (var2 == nil) and not var2.canEditOnBuild
end

local function hasSelectedOptions(selectedOptionId): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return typeof(selectedOptionId) == "string" or typeof(selectedOptionId) == "table" and #selectedOptionId > 0
end

local function AnswerStackSection(tbl4)
    local var2 = useLocalization({
        customAnswer = LocalizationStrings.ANSWER_STACK_CUSTOM_ANSWER,
        next = LocalizationStrings.ANSWER_STACK_NEXT,
        submit = LocalizationStrings.ANSWER_STACK_SUBMIT
    })
    local bool1 = useIsChatReadOnly()
    local prompt = tbl4.prompt
    local question = prompt.question
    local customResponseText = prompt.customResponseText
    local bool2 = tbl4.isActive == true and not bool1
    local onAnswerSelected = if bool1 then nil else tbl4.onAnswerSelected
    local bool3 = question.responseType == "multi_select"
    local confirmLabel = if prompt.isLastQuestion == false then var2.next else var2.submit
    local createElement = React.createElement
    local var4 = View
    local tbl5 = {
        LayoutOrder = tbl4.LayoutOrder,
        tag = "col gap-medium size-full-0 auto-y",
        testId = `ChatTurnBlock.AnswerStack.{question.id}`
    }
    local tbl6 = {
        Question = React.createElement(FoundationText, {
            LayoutOrder = 1,
            Text = question.question,
            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis"
        }),
        Answers = 0
    }
    local element

    if customResponseText ~= nil then
        element = React.createElement(OptionSelector, {
            LayoutOrder = 2,
            title = var2.customAnswer,
            description = customResponseText,
            isSelected = true,
            testId = `AnswerStack.{question.id}.CustomAnswer`,
            onActivated = function() end
        })
    elseif #question.options > 0 then
        local createElement2 = React.createElement
        local var5 = AnswerStack
        local tbl7 = {
            LayoutOrder = 2,
            options = question.options,
            selectedOptionId = prompt.selectedOptionId,
            selectionMode = if bool3 then "multi" else "single",
            confirmLabel = confirmLabel,
            isConfirmDisabled = not hasSelectedOptions(prompt.selectedOptionId),
            onConfirm = if bool3 and bool2 then tbl4.onAnswerConfirmed else nil,
            testId = `AnswerStack.{question.id}`,
            onOptionSelected = 0
        }

        function tbl7.onOptionSelected(arg1)
            if onAnswerSelected == nil then
                return
            end

            if bool3 then
                if bool2 then
                    onAnswerSelected(question, arg1)
                end
            elseif prompt.selectedOptionId == nil then
                onAnswerSelected(question, arg1)
            end
        end

        element = createElement2(var5, tbl7)
    else
        element = nil
    end

    tbl6.Answers = element
    return createElement(var4, tbl5, tbl6)
end

local function PlanProposalSection(tbl4)
    local bool1 = useIsChatReadOnly()
    local planProposal = tbl4.planProposal
    local bool2 = not (planProposal.isAccepted == true) and planProposal.feedbackText == nil
    local plan = React.createElement(AgentPlanCard, {
        layoutOrder = 1,
        title = planProposal.title,
        textContent = planProposal.textContent,
        summary = planProposal.summary,
        onBuild = tbl4.onPlanAccepted or function() end,
        isBuildDisabled = not bool2 or bool1,
        testId = "ChatTurnBlock.PlanProposal"
    })

    if planProposal.feedbackText == nil then
        return React.createElement(
            View,
            {
                LayoutOrder = tbl4.LayoutOrder,
                tag = "col gap-medium size-full-0 auto-y"
            },
            { Plan = plan }
        )
    end

    return React.createElement(View, {
        LayoutOrder = tbl4.LayoutOrder,
        tag = "col gap-medium size-full-0 auto-y"
    }, {
        Plan = plan,
        Feedback = React.createElement(
            ChatUserMessage,
            {
                LayoutOrder = 2,
                message = {
                    kind = "user_message",
                    text = planProposal.feedbackText
                }
            }
        )
    })
end

local function AgentMessageSegment(tbl4)
    local var2 = useReactiveValue(tbl4.segment.text)

    local var3 = useLocalization({
        assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
        assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED
    })
    local var4 = React.useContext(LocalizationRoactContext)
    if var2 == LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
        var2 = var3.assistantResponseFailed
    elseif var2 == LocalizationStrings.CHAT_ASSISTANT_STOPPED then
        var2 = var3.assistantStopped
    end
    if tbl4.segment.errorCode ~= nil then
        var2 = var4:Format(LocalizationStrings.CHAT_ERROR_CODE_TEXT, { ERROR_CODE = tbl4.segment.errorCode, ERROR_TEXT = var2 })
    end

    local var5 = Foundation.Hooks.useTokens()
    local markdownRendererProps = React.useMemo(function()
        return getMarkdownRendererProps(var5, tbl4.markdownTextStyle)
    end, { var5, tbl4.markdownTextStyle })
    if var2 == "" then
        return nil
    elseif tbl4.segment.isError then
        return React.createElement(View, {
            LayoutOrder = tbl4.LayoutOrder,
            tag = "row align-y-center gap-xsmall size-full-0 auto-y",
            testId = "ChatTurnBlock.ErrorMessage"
        }, {
            Icon = React.createElement(Icon, {
                LayoutOrder = 1,
                name = IconName.CircleX,
                variant = IconVariant.Filled,
                size = IconSize.Small,
                style = var5.Color.System.Alert,
                testId = "ChatTurnBlock.ErrorMessage.Icon"
            }),
            Text = React.createElement(
                FoundationText,
                {
                    LayoutOrder = 2,
                    Text = var2,
                    tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis"
                }
            )
        })
    end

    return React.createElement(MarkdownViewer, {
        Markdown = var2,
        WrapperProps = {
            LayoutOrder = tbl4.LayoutOrder,
            tag = "size-full-0 auto-y text-body-medium content-emphasis"
        },
        MarkdownRendererProps = markdownRendererProps
    })
end

local function PlaytestCardSection(tbl4)
    local isPublishDisabled = useIsPlaceVersionLive(if tbl4.onPublish == nil then nil else tbl4.placeId, tbl4.publishedVersionNumber)
    return React.createElement(PlaytestCompletedCard, {
        LayoutOrder = tbl4.LayoutOrder,
        onPlaytest = tbl4.onPlaytest,
        onPublish = tbl4.onPublish,
        isPublishDisabled = isPublishDisabled or tbl4.isPublishDisabled == true,
        isPlaytestDisabled = tbl4.isPlaytestDisabled,
        isLoading = tbl4.isLoading
    })
end

local function DevProductProposalSection(tbl4)
    local isReadOnly = useIsChatReadOnly()
    local devProductProposal = tbl4.devProductProposal
    local bool2 = not (devProductProposal.isApproved == true) and devProductProposal.isRejected ~= true
    return React.createElement(View, {
        LayoutOrder = tbl4.LayoutOrder,
        tag = "col gap-medium size-full-0 auto-y"
    }, {
        DevProduct = React.createElement(AgentDevProductCard, {
            layoutOrder = 1,
            action = devProductProposal.action,
            name = devProductProposal.name,
            description = devProductProposal.description,
            priceInRobux = devProductProposal.priceInRobux,
            productId = devProductProposal.productId,
            imageAssetId = devProductProposal.imageAssetId,
            productType = devProductProposal.productType,
            itemKind = devProductProposal.itemKind,
            itemId = devProductProposal.itemId,
            cancelRenewals = devProductProposal.cancelRenewals,
            onApprove = tbl4.onApprove or function() end,
            onReject = tbl4.onReject or function() end,
            isActionDisabled = not bool2,
            isReadOnly = isReadOnly,
            isPending = devProductProposal.isPending,
            hasError = devProductProposal.hasError,
            errorCause = devProductProposal.errorCause,
            canRetry = devProductProposal.canRetry,
            testId = "ChatTurnBlock.DevProductProposal"
        })
    })
end

local function renderClientToolSegment(segment, layoutOrder: number, arg1)
    if FFlagBuildExperienceAnswerForm and segment.answeredPrompts ~= nil then
        return React.createElement(AnswersCardContainer, { LayoutOrder = layoutOrder, prompts = segment.answeredPrompts })
    end

    if FFlagBuildExperienceAnswerForm and segment.answerStackPrompt ~= nil then
        return nil
    end
    if segment.answerStackPrompt ~= nil then
        return React.createElement(AnswerStackSection, {
            LayoutOrder = layoutOrder,
            prompt = segment.answerStackPrompt,
            isActive = segment.isActive,
            onAnswerSelected = if segment.isActive then arg1.onAnswerSelectedByToolCallId[segment.toolCallId] else nil,
            onAnswerConfirmed = if segment.isActive then arg1.onAnswerConfirmedByToolCallId[segment.toolCallId] else nil
        })
    end

    if segment.planProposal ~= nil then
        return React.createElement(PlanProposalSection, {
            LayoutOrder = layoutOrder,
            planProposal = segment.planProposal,
            onPlanAccepted = if segment.isActive then arg1.onPlanAcceptedByToolCallId[segment.toolCallId] else nil
        })
    end

    if not FFlagBuildExperienceManageDevProduct or segment.devProductProposal == nil then
        return nil
    end

    return React.createElement(DevProductProposalSection, {
        LayoutOrder = layoutOrder,
        devProductProposal = segment.devProductProposal,
        onApprove = if segment.isActive then arg1.onDevProductApprovedByToolCallId[segment.toolCallId] else nil,
        onReject = if segment.isActive then arg1.onDevProductRejectedByToolCallId[segment.toolCallId] else nil
    })
end

local function renderWorkSegment(segment, layoutOrder: number, markdownTextStyle, clockBinding, arg1, tbl4)
    if segment.kind == "agent_message" then
        return React.createElement(
            AgentMessageSegment,
            { LayoutOrder = layoutOrder, segment = segment, markdownTextStyle = markdownTextStyle }
        )
    elseif segment.kind == "activity_summary" then
        if not FFlagBuildExperienceStepList then
            return React.createElement(TurnActivitySummary, { LayoutOrder = layoutOrder, segment = segment, clockBinding = clockBinding })
        end

        return React.createElement(TurnStepListContainer, {
            LayoutOrder = layoutOrder,
            segment = segment,
            startIndex = if tbl4 == nil then nil else tbl4.startIndex,
            isLastList = tbl4 == nil or tbl4.isLastList,
            onRowCount = if tbl4 == nil then nil else tbl4.onRowCount,
            openRows = if tbl4 == nil then nil else tbl4.openRows,
            onToggleRow = if tbl4 == nil then nil else tbl4.onToggleRow
        })
    elseif segment.kind == "client_tool" then
        return renderClientToolSegment(segment, layoutOrder, arg1)
    else
        return nil
    end
end

local function renderStepCounters(tbl4)
    local tbl5 = {}
    for _, segment in tbl4 do
        if segment.kind == "activity_summary" then
            tbl5[segment.key] = React.createElement(TurnStepCounter, { segment = segment })
        end
    end
    return React.createElement(React.Fragment, nil, tbl5)
end

local function useStepListState(tbl4)
    local userChoice, setUserChoice = React.useState(nil)
    local var4, var5 = React.useState(false)
    local var6, var7 = React.useState({})
    local openRows, var9 = React.useState({})
    local onToggleRow = React.useCallback(function(str1: string)
        var9(function(tbl5)
            local var10 = table.clone(tbl5)
            var10[str1] = tbl5[str1] ~= true
            return var10
        end)
    end, {})
    local onRowCount = React.useCallback(function(str1: string, num1: number)
        var7(function(tbl5)
            if tbl5[str1] == num1 then
                return tbl5
            end
            local var11 = table.clone(tbl5)
            var11[str1] = num1
            return var11
        end)
    end, {})

    local var12 = nil
    local num1 = 0
    local num2 = 0
    local bool1 = false
    local startIndexByKey = {}
    local key = nil
    local num3 = 0
    for _, value in tbl4 do
        if value.kind == "agent_message" then
            num1 += 1
        elseif value.kind == "activity_summary" then
            bool1 = bool1 or value.summaryKind == "completed"
            startIndexByKey[value.key] = num3
            local var13 = var6[value.key] or 0
            if var13 > 0 then
                num3 += var13
                key = value.key
                num2 = num1
                var12 = value
            else
                num2 = num1
                var12 = value
            end
        end
    end

    local var13 = useReactiveValue(if var12 ~= nil then var12.activityItems else tbl2)
    local var14 = bool1 or stepSentences.hasSteps(var13)
    React.useLayoutEffect(function()
        if var14 then
            var5(true)
        end
        return nil
    end, { var14 })

    local var15 = var4 or var1 and var14
    if userChoice ~= nil then
        var15 = userChoice
    end

    return {
        headerSegment = var12,
        agentMessagesBeforeHeader = num2,
        userChoice = userChoice,
        setUserChoice = setUserChoice,
        isExpanded = var15,
        onRowCount = onRowCount,
        startIndexByKey = startIndexByKey,
        lastListKey = key,
        openRows = openRows,
        onToggleRow = onToggleRow
    }
end

local function TurnWorkSegment(tbl4)
    local var2 = useReactiveValue(tbl4.segment.label or "")
    local workedDurationSeconds = tbl4.segment.workedDurationSeconds
    local var3 = if workedDurationSeconds == nil then nil else math.max(0, math.floor(workedDurationSeconds + 0.5))
    local actionCount = tbl4.segment.actionCount or 0
    local var4 = useLocalization
    local tbl5 = { summary = 0, turnActivity = 0 }
    local chatOneTaskCompleted

    if var3 ~= nil and var3 < 60 then
        chatOneTaskCompleted = {
            LocalizationStrings.CHAT_WORKED_SECONDS,
            SECONDS = var3
        }
    elseif var3 ~= nil then
        chatOneTaskCompleted = {
            [1] = nil,
            [1] = nil,
            LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS
        }
        local var5 = var3 / 60
        chatOneTaskCompleted.MINUTES = math.floor(var5)
        chatOneTaskCompleted.REM_SECONDS = var3 % 60
    elseif actionCount == 1 then
        chatOneTaskCompleted = LocalizationStrings.CHAT_ONE_TASK_COMPLETED
    else
        chatOneTaskCompleted = actionCount > 1 and {
            LocalizationStrings.CHAT_TASKS_COMPLETED,
            NUM_COMPLETED_TASKS = actionCount
        } or nil
    end

    tbl5.summary = chatOneTaskCompleted

    tbl5.turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
    local var5 = var4(tbl5)

    if var3 ~= nil or actionCount > 0 then
        var2 = var5.summary
    elseif var2 == LocalizationStrings.CHAT_TURN_ACTIVITY then
        var2 = var5.turnActivity
    end

    local var6 = useReactiveValue(tbl4.segment.segments)
    local var7, var8 = React.useState(false)
    local var9 = nil
    local var10 = nil
    if FFlagBuildExperienceChatAccordionScrollAnchor then
        var9 = React.useRef(nil)
        var10 = React.useContext(ChatScrollAnchorContext)
    end
    local var11 = Foundation.Hooks.useTokens()
    local var12 = if FFlagBuildExperienceStepList then useStepListState(var6) else nil
    local headerSegment = if var12 == nil then nil else var12.headerSegment
    local var13 = not (var12 == nil or headerSegment == nil) and not var12.isExpanded and (tbl4.isDone or var12.userChoice ~= nil)
    local isExpanded = not var13
    local var14 = tbl4.isDone and not FFlagBuildExperienceStepList
    local var15 = not tbl4.isDone or var7 or FFlagBuildExperienceStepList
    local var16 = if var1 then React.useContext(TurnWorkTelemetryContext) else nil
    local setUserChoice = if var12 == nil then nil else var12.setUserChoice
    local useCallback = React.useCallback
    local function func1()
        if FFlagBuildExperienceChatAccordionScrollAnchor and var10 ~= nil and var9 ~= nil then
            var10(var9.current)
        end
        if setUserChoice ~= nil then
            if var16 ~= nil then
                var16.recordHeaderToggle(not isExpanded)
            end
            setUserChoice(not isExpanded)
            return
        end
        var8(function(bool2: boolean): boolean
            return not bool2
        end)
    end

    local var17 = var10
    local var18 = if FFlagBuildExperienceStepList then isExpanded else nil
    local var19 = if var1 then var16 else nil
    local onActivated = useCallback(func1, { var17, setUserChoice, var18, var19 })

    if var1 then
        React.useEffect(function()
            if var16 ~= nil then
                var16.setHeaderExpanded(not (headerSegment == nil) and isExpanded)
            end
            return nil
        end, { var16, headerSegment ~= nil, isExpanded })
    end

    local tbl6 = {}
    if var15 then
        local num1 = 1
        for _, value in var6 do
            if var13 and (value.kind ~= "client_tool" or not value.isActive) then
                continue
            end

            local func2 = renderWorkSegment

            local markdownTextStyle = tbl4.markdownTextStyle
            local clockBinding = tbl4.clockBinding
            local localToolActions = tbl4.localToolActions
            local tbl7 = if var12 == nil then nil else {
                startIndex = var12.startIndexByKey[value.key] or 0,
                isLastList = value.key == var12.lastListKey,
                onRowCount = var12.onRowCount,
                openRows = var12.openRows,
                onToggleRow = var12.onToggleRow
            }
            local var21 = func2(value, num1, markdownTextStyle, clockBinding, localToolActions, tbl7)

            if var21 == nil then
                continue
            end

            if FFlagBuildExperienceChatCardEmphasis then
                var21 = React.createElement(ChatCardEmphasisPositionProvider, { childOrder = num1 }, var21)
            end

            tbl6[value.key] = var21
            num1 += 1
        end
    end

    local createElement = React.createElement
    local var21 = View
    local tbl7 = {
        LayoutOrder = tbl4.LayoutOrder,
        tag = if FFlagBuildExperienceStepList then "col gap-small size-full-0 auto-y" else "col gap-medium size-full-0 auto-y",
        testId = "ChatTurnBlock.TurnWork"
    }

    local tbl8 = { Summary = 0, Header = 0, Work = 0, StepCounters = 0 }
    local var22

    if var14 then
        local createElement2 = React.createElement
        local var23 = View
        local tbl9 = {
            LayoutOrder = 1,
            ref = var9,
            onActivated = onActivated,
            stateLayer = {
                affordance = StateLayerAffordance.None
            },
            tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
            testId = "ChatTurnBlock.TurnWork.Summary"
        }

        local tbl10 = {
            Chevron = React.createElement(Icon, {
                LayoutOrder = 1,
                name = if var7 then IconName.ChevronLargeDown else IconName.ChevronLargeRight,
                size = IconSize.XSmall,
                style = var11.Color.Content.Muted
            }),
            Label = React.createElement(
                FoundationText,
                {
                    LayoutOrder = 2,
                    Text = var2,
                    tag = "fill text-body-medium text-wrap text-align-x-left content-muted"
                }
            )
        }
        var22 = createElement2(var23, tbl9, tbl10)
    else
        var22 = nil
    end

    tbl8.Summary = var22

    tbl8.Header = if headerSegment == nil then nil else React.createElement(TurnWorkHeaderContainer, {
        LayoutOrder = 1,
        segment = headerSegment,
        isDone = tbl4.isDone,
        doneText = var2,
        agentMessageCount = if var12 == nil then 0 else var12.agentMessagesBeforeHeader,
        isExpanded = isExpanded,
        onActivated = onActivated,
        summaryRef = var9,
        clockBinding = tbl4.clockBinding
    })

    tbl8.Work = if var15 and (not var13 or next(tbl6) ~= nil) then React.createElement(View, {
        LayoutOrder = if var14 or headerSegment ~= nil then 2 else 1,
        tag = {
            ["col gap-xlarge size-full-0 auto-y padding-left-large"] = var14,
            ["col gap-xlarge size-full-0 auto-y"] = not var14
        },
        testId = "ChatTurnBlock.TurnWork.Content"
    }, tbl6) else nil

    tbl8.StepCounters = if var16 == nil then nil else renderStepCounters(var6)
    return createElement(var21, tbl7, tbl8)
end

return React.memo(function(tbl4) -- name: ChatTurnBlock
    local turn = tbl4.turn
    local turnState = turn.turnState
    local turnKey = turn.turnKey
    local startSequenceId = turn.startSequenceId
    local endSequenceId = turn.endSequenceId
    local optimisticLocalTools = turn.optimisticLocalTools
    local setupErrorText = turn.setupErrorText
    local universeId = turn.universeId
    local sessionId = turn.sessionId
    local isDone = turn.isDone
    local isLatestPublishTurn = turn.isLatestPublishTurn

    local segments = React.useMemo(function()
        if turnState ~= nil then
            return turnProjection.projectActiveTurnSegments(turnState, {
                turnKey = turnKey,
                universeId = universeId,
                sessionId = sessionId,
                startSequenceId = startSequenceId,
                endSequenceId = endSequenceId,
                optimisticLocalTools = optimisticLocalTools,
                showPlaytestCta = isLatestPublishTurn
            })
        elseif setupErrorText ~= nil then
            return turnProjection.projectSetupErrorSegments(setupErrorText, { turnKey = turnKey })
        end
        return turnProjection.projectLoadingTurnSegments({ turnKey = turnKey })
    end, {
        turnState,
        turnKey,
        startSequenceId,
        endSequenceId,
        optimisticLocalTools,
        setupErrorText,
        universeId,
        sessionId,
        isLatestPublishTurn
    })

    local var3 = React.useRef(nil)

    React.useEffect(function()
        if isDone then
            var3.current = nil
            return
        end

        local current = os.clock()
        local bool1 = var3.current == nil
        local var4 = if var3.current == nil then 0 else (current - var3.current) * 1000
        reportTurnActivityGap.log(var4, bool1, universeId)
        var3.current = current
    end, { isDone, segments, universeId })

    local turnFeedbackIds = useReactiveValue(turn.turnFeedbackIds or tbl1)

    local var5 = not FFlagBuildAgentAdCampaignCard and {}
        or useAgentAdCampaignTurnCards({
            segments = segments,
            sessionId = sessionId,
            universeId = universeId,
            isPageVisible = tbl4.isPageVisible,
            scrollingFrameRef = tbl4.scrollingFrameRef,
            getCardState = tbl4.getAgentAdCampaignCardState,
            isCreateDisabled = tbl4.isAgentAdCampaignCreateDisabled,
            onOfferSelected = tbl4.onAgentAdCampaignOfferSelected
        })

    local localToolActions = tbl4.localToolActions or tbl3
    local emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis
    local messageText = if turnState == nil then nil else turnProjection.getFinalAssistantMessageText(turnState)
    local var7 = if FFlagBuildCheckGamePermissions then React.useContext(ChatPermissionsContext) else nil
    local isPlaytestDisabled = not (var7 == nil) and not var7.canEdit
    local isPublishDisabled = not (var7 == nil) and not var7.canPublish
    local onPlaytest = tbl4.onPlaytest
    local var2 = React.useCallback(function()
        sendBuildExperienceEvent("PLAYTEST_CLICK", {
            universeId = turnFeedbackIds.universeId,
            placeId = turnFeedbackIds.placeId,
            conversationId = turnFeedbackIds.sessionId,
            messageId = turnFeedbackIds.sequenceId
        }, FFlagBuildEventsUpdate1 and { context = "chat_widget" } or nil)
        if onPlaytest ~= nil then
            onPlaytest()
        end
    end, { onPlaytest, turnFeedbackIds })

    local var9 = React.useRef(false)
    React.useEffect(function()
        if var9.current or onPlaytest == nil then
            return
        end
        local bool3 = false
        for _, value in segments do
            if value.kind == "playtest_cta" then
                bool3 = true
                break
            end
        end

        if not bool3 then
            return
        end
        var9.current = true
        sendBuildExperienceEvent("PLAYTEST_IMPRESSION", {
            universeId = turnFeedbackIds.universeId,
            placeId = turnFeedbackIds.placeId,
            conversationId = turnFeedbackIds.sessionId,
            messageId = turnFeedbackIds.sequenceId
        })
    end, { segments, onPlaytest, turnFeedbackIds })

    local var10 = nil
    if var1 and turnState ~= nil then
        if turnState.status == "failed" or turnState.stopReason == "error" then
            var10 = "failed"
        elseif turnState.status == "cancelled" or turnState.stopReason == "cancelled" then
            var10 = "stopped"
        end
    end

    local var11 = if var1 then useTurnWorkTelemetry(isDone, not (turnState == nil) and not isDone, {
        universeId = turnFeedbackIds.universeId,
        placeId = turnFeedbackIds.placeId,
        conversationId = turnFeedbackIds.sessionId,
        messageId = turnFeedbackIds.sequenceId,
        turnId = turnFeedbackIds.turnId
    }, var10) else nil

    if var1 then
        local bool3 = false
        for _, value in segments do
            if value.kind == "turn_work" then
                bool3 = true
            end
        end

        React.useLayoutEffect(function()
            if var11 ~= nil and not bool3 then
                var11.setHeaderExpanded(false)
            end
            return nil
        end, { var11, bool3 })
    end

    local tbl5 = {}
    local num1 = 1
    for _, segment in segments do
        local element = nil
        if segment.kind == "agent_message" or segment.kind == "activity_summary" or segment.kind == "client_tool" then
            element = renderWorkSegment(segment, num1, emphasis, tbl4.clockBinding, localToolActions)
        elseif segment.kind == "turn_work" then
            element = React.createElement(TurnWorkSegment, {
                LayoutOrder = num1,
                segment = segment,
                isDone = isDone,
                markdownTextStyle = emphasis,
                clockBinding = tbl4.clockBinding,
                localToolActions = localToolActions
            })
        elseif segment.kind == "playtest_cta" and onPlaytest ~= nil then
            if FFlagBuildExperiencePlaytestCardPublishCta then
                element = React.createElement(PlaytestCardSection, {
                    LayoutOrder = num1,
                    onPlaytest = var2,
                    onPublish = tbl4.onPublish,
                    isLoading = tbl4.isPlaytestLoading,
                    isPlaytestDisabled = isPlaytestDisabled,
                    isPublishDisabled = isPublishDisabled,
                    placeId = turnFeedbackIds.placeId,
                    publishedVersionNumber = turnFeedbackIds.publishedVersionNumber
                })
            else
                element = React.createElement(
                    PlaytestCompletedCard,
                    {
                        LayoutOrder = num1,
                        onPlaytest = var2,
                        isLoading = tbl4.isPlaytestLoading,
                        isPlaytestDisabled = isPlaytestDisabled
                    }
                )
            end
        elseif segment.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
            local var12 = var5[segment.toolCallId]
            local state = var12.state
            local var13 = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.campaignId == nil then nil else state

            if var13 ~= nil then
                local tbl6 = if FFlagBuildExperienceAdsAndRobuxTelemetry then {
                    context = "agent_card",
                    toolCallId = segment.toolCallId,
                    state = var13.variant or "active"
                } else nil
                local var14 = tbl6
                local createElement = React.createElement
                local var15 = AdCampaignIsActiveCard
                local tbl7 = {
                    LayoutOrder = num1,
                    variant = var13.variant,
                    campaignStartDate = var13.campaignStartDate,
                    campaignEndDate = var13.campaignEndDate,
                    isDisabled = tbl4.onAgentAdCampaignActive == nil,
                    onActivated = 0
                }

                function tbl7.onActivated()
                    if FFlagBuildExperienceAdsAndRobuxTelemetry and var14 ~= nil then
                        sendBuildExperienceEvent("AD_CAMPAIGN_VIEW_CLICK", { universeId = universeId, conversationId = sessionId }, var14)
                    end
                    if tbl4.onAgentAdCampaignActive ~= nil then
                        tbl4.onAgentAdCampaignActive()
                    end
                end

                element = createElement(var15, tbl7)
            elseif segment.offers ~= nil and not var12.isPending then
                element = React.createElement(AdUpsellCard, {
                    LayoutOrder = num1,
                    freePromotionsRemaining = segment.availableCreditsSnapshot,
                    isCreatePending = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil then state.eligibilityStatus == "loading" else nil,
                    eligibilityError = if FFlagBuildAgentAdCampaignRefreshEligibility and state ~= nil and state.eligibilityStatus ~= "loading" then state.eligibilityStatus else nil,
                    fundingType = var12.fundingType,
                    containerRef = var12.cardRef,
                    isCreateDisabled = var12.isCreateDisabled,
                    onCreate = var12.onCreate
                })
            end
        end

        if element == nil then
            continue
        end

        if FFlagBuildExperienceChatCardEmphasis then
            element = React.createElement(
                ChatCardEmphasisPositionProvider,
                {
                    messageOrder = tbl4.LayoutOrder or 0,
                    segmentOrder = num1
                },
                element
            )
        end
        tbl5[segment.key] = element
        num1 += 1
    end

    local createElement = React.createElement
    local var12 = View
    local tbl6 = {
        LayoutOrder = tbl4.LayoutOrder,
        tag = "row gap-small size-full-0 auto-y"
    }
    local tbl7 = {
        Message = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "col gap-xsmall size-full-0 auto-y",
                testId = "ChatTurnBlock.Message"
            },
            {
                Content = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "col gap-xlarge size-full-0 auto-y",
                        testId = "ChatTurnBlock.Message.Content"
                    },
                    tbl5
                ),
                Feedback = if isDone then React.createElement(
                    AgentTurnFeedback,
                    {
                        LayoutOrder = 2,
                        messageText = messageText,
                        turnFeedbackIds = turnFeedbackIds,
                        testId = "ChatTurnBlock.UserFeedback"
                    }
                ) else nil
            }
        )
    }
    local element = createElement(var12, tbl6, tbl7)

    if var11 == nil or turnState == nil then
        return element
    end

    return React.createElement(TurnWorkTelemetryContext.Provider, { value = var11 }, element)
end)
