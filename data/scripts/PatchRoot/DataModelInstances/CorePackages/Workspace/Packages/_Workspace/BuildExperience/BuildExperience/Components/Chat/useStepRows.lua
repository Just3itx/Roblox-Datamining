-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(BuildExperienceParent.Localization).LocalizationRoactContext

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local stepListToolLabels = require(script.Parent.stepListToolLabels)

local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue

local tbl1 = {}
local tbl2 = {}

local function localizeFailedActivityLabel(title: string?, str1: string?, str2: string, arg1)
    if str1 == nil or str1 == "" then
        str1 = nil
    end

    if str1 == nil then
        local runningKey = stepListToolLabels.getRunningKey(title)
        if runningKey ~= nil then
            local success, result = pcall(arg1.Format, arg1, runningKey)
            if success then
                str1 = result
            end
        end
    end

    local chatToolFailedWithTitle = LocalizationStrings.CHAT_TOOL_FAILED_WITH_TITLE
    local tbl3 = { TITLE = 0 }
    if str1 then
        str2 = str1
    elseif typeof(title) == "string" and title ~= "" then
        str2 = title
    end

    tbl3.TITLE = str2
    return arg1:Format(chatToolFailedWithTitle, tbl3)
end

local function localizeStepLabel(str1: string, arg1, tbl3, str2: string, arg2)
    if tbl3[str1] == nil and arg1 ~= nil and arg1.kind == "tool_call" and arg1.status == "failed" then
        return localizeFailedActivityLabel(arg1.title, arg1.displaySummary, str2, arg2)
    end

    return localizeActivityLabel(str1, arg1, tbl3, str2, arg2, stepListToolLabels.getRunningKey)
end

return {
    localizeStepLabel = localizeStepLabel,
    useStepRows = function(arg1)
        local tool = useLocalization({ tool = LocalizationStrings.CHAT_TOOL }).tool

        local var1 = React.useContext(LocalizationRoactContext)

        local var2 = useReactiveValue(arg1.activityItems or tbl1)
        local var3 = useReactiveValue(arg1.isLoading or false)

        return React.useMemo(function()
            return stepSentences.buildStepRows(var2, function(arg2)
                return localizeStepLabel(LocalizationStrings.CHAT_TOOL, arg2, tbl2, tool, var1)
            end, var3)
        end, {
            var2,
            var3,
            tool,
            var1
        })
    end
}
