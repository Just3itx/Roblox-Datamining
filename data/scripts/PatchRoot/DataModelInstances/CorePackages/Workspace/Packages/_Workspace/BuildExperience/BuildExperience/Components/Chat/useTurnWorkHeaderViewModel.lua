-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)

local chatConstants = require(BuildExperience.Chat.chatConstants)
local _chatTypes = require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useActivitySummaryLabel = require(script.Parent.useActivitySummaryLabel).useActivitySummaryLabel

local useStallState = activityLabelHelpers.useStallState

local function formatTitleForDuration(localizationContext, title: string, num1: number)
    if num1 < 60 then
        return localizationContext:Format(LocalizationStrings.CHAT_STEP_FOR_SECONDS, { TITLE = title, SECONDS = tostring(num1) })
    end

    local chatStepForMinutesSeconds = LocalizationStrings.CHAT_STEP_FOR_MINUTES_SECONDS
    local tbl1 = {
        TITLE = title,
        MINUTES = tostring(math.floor(num1 / 60)),
        REM_SECONDS = tostring(num1 % 60)
    }
    return localizationContext:Format(chatStepForMinutesSeconds, tbl1)
end

local function useTurnWorkHeaderViewModel(tbl1)
    local segment = tbl1.segment
    local var1 = useActivitySummaryLabel(segment)
    local localizationContext = var1.localizationContext
    local label = var1.label
    local doneText = tbl1.doneText
    local bool1 = segment.isWaitingForLocalTool == true
    local var2 = if FFlagBuildExperiencePromptStallMessage then useStallState(segment, var1.labelSource, #var1.activityItems) else nil
    local clockBinding = tbl1.clockBinding

    local var3 = React.useRef(nil)
    local id = if var1.runningKey ~= nil then `{segment.key}:{var1.runningKey}` else `{tbl1.agentMessageCount}:{var1.labelSource}`

    if var3.current == nil or var3.current.id ~= id then
        var3.current = {
            id = id,
            startedAt = clockBinding:getValue()
        }
    end
    local bool2 = var1.labelSource == chatConstants.ASSISTANT_LOADING_TEXT
    local takingLongerText = var1.takingLongerText
    return {
        text = React.useMemo(function()
            if tbl1.isDone then
                return doneText
            end
            return clockBinding:map(function(num1: number)
                if FFlagBuildExperiencePromptStallMessage and bool2 and not bool1 and var2 ~= nil and takingLongerText ~= nil then
                    local lastProgressAt = var2.lastProgressAt or num1
                    var2.lastProgressAt = lastProgressAt
                    if num1 - lastProgressAt >= chatConstants.PROMPT_STALL_SECONDS then
                        return takingLongerText
                    end
                end
                local current = var3.current
                if bool1 then
                    return label
                end
                return formatTitleForDuration(localizationContext, label, math.max(0, math.floor(num1 - current.startedAt)))
            end)
        end, {
            tbl1.isDone,
            doneText,
            label,
            bool2,
            bool1,
            takingLongerText,
            var2,
            localizationContext,
            clockBinding
        })
    }
end

return useTurnWorkHeaderViewModel
