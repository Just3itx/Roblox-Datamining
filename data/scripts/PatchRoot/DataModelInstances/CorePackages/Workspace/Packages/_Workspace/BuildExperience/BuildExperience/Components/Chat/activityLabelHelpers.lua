-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local _Signals = require(BuildExperienceParent.Signals)
local SignalsReact = require(BuildExperienceParent.SignalsReact)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local FFlagBuildExperienceManageMonetizationTool = require(BuildExperienceParent.SharedFlags).FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceToolDisplaySummary = require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)

local function constantSource(): number
    return 0
end

return {
    useReactiveValue = function(arg1)
        local var1 = React.useCallback(function(arg2)
            if typeof(arg1) == "function" then
                return arg1(arg2)
            end
            if typeof(arg2) == "function" then
                arg2(constantSource)
            end
            return arg1
        end, { arg1 })

        return (SignalsReact.useSignalState(var1))
    end,
    localizeActivityLabel = function(str1: string, arg1, tbl1, str2: string, tbl2, func1: ((...any) -> (...any))?)
        local var1 = tbl1[str1]
        if var1 ~= nil then
            return var1
        end
        local var2 = FFlagBuildExperienceStepList and func1 ~= nil
        if arg1 == nil or arg1.kind ~= "tool_call" then
            return str1
        elseif FFlagBuildExperienceToolDisplaySummary
            and arg1.status ~= "failed"
            and typeof(arg1.displaySummary) == "string"
            and arg1.displaySummary ~= ""
        then
            return arg1.displaySummary
        else
            local var3 = if typeof(arg1.title) == "string" and arg1.title ~= "" then arg1.title else LocalizationStrings.CHAT_TOOL

            local getChatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey
            local var4 = if var2 and func1 ~= nil and arg1.status ~= "failed" then func1(arg1.title) else getChatToolActivityLocalizationKey(arg1.title, arg1.status)

            if var4 ~= nil then
                if not FFlagBuildExperienceManageMonetizationTool then
                    return tbl2:Format(var4)
                end
                local success, result = pcall(tbl2.Format, tbl2, var4)
                if success then
                    return result
                end
            end
            if var3 == LocalizationStrings.CHAT_TOOL then
                var3 = str2
            end

            if arg1.status == "completed" and not var2 then
                return tbl2:Format(LocalizationStrings.CHAT_TOOL_FINISHED, { TITLE = var3 })
            elseif arg1.status == "failed" then
                return tbl2:Format(LocalizationStrings.CHAT_TOOL_FAILED, { TITLE = var3 })
            end

            return tbl2:Format(LocalizationStrings.CHAT_TOOL_RUNNING, { title = var3 })
        end
    end,
    useStallState = function(segment, label: string, activityCount: number)
        local current = React.useRef({ segment = nil, label = "", activityCount = 0, lastProgressAt = nil }).current
        if current.segment ~= segment or current.label ~= label or current.activityCount ~= activityCount then
            current.segment = segment
            current.label = label
            current.activityCount = activityCount
            current.lastProgressAt = nil
        end
        return current
    end
}
