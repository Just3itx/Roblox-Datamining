-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(BuildExperienceParent.Localization).LocalizationRoactContext

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useStepRows = require(script.Parent.useStepRows)

local useReactiveValue = activityLabelHelpers.useReactiveValue
local localizeStepLabel = useStepRows.localizeStepLabel
local useStepRows2 = useStepRows.useStepRows

local tbl1 = {}

return {
    useActivitySummaryLabel = function(arg1)
        local var1 = useLocalization({
            assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
            assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
            assistantTakingLonger = if FFlagBuildExperiencePromptStallMessage then LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER else nil,
            questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER,
            questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE,
            questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE,
            tool = LocalizationStrings.CHAT_TOOL
        })

        local localizationContext = React.useContext(LocalizationRoactContext)
        local labelSource = useReactiveValue(arg1.label or "")

        local activityItems = useReactiveValue(arg1.activityItems or tbl1)
        local var5 = useReactiveValue(arg1.isLoading or false)
        local var6 = useStepRows2(arg1)
        local tbl2 = {
            [LocalizationStrings.CHAT_ASSIGNING_TASKS] = var1.assigningTasks,
            [LocalizationStrings.CHAT_ASSISTANT_LOADING] = var1.assistantLoading,
            [LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = var1.questionComposerAnswer,
            [LocalizationStrings.CHAT_QUESTION_MULTIPLE] = var1.questionMultiple,
            [LocalizationStrings.CHAT_QUESTION_SINGLE] = var1.questionSingle
        }

        local bool1 = arg1.isWaitingForLocalTool == true or tbl2[labelSource] ~= nil
        local var7 = nil
        if var5 and not bool1 then
            for _, value in var6 do
                if value.isRunning == true then
                    var7 = value
                    break
                end
            end
        end

        return {
            label = if var7 ~= nil then var7.title else localizeStepLabel(labelSource, arg1.summaryToolActivity, tbl2, var1.tool, localizationContext),
            runningKey = if var7 == nil then nil else var7.key,
            labelSource = labelSource,
            activityItems = activityItems,
            takingLongerText = var1.assistantTakingLonger,
            localizationContext = localizationContext
        }
    end
}
