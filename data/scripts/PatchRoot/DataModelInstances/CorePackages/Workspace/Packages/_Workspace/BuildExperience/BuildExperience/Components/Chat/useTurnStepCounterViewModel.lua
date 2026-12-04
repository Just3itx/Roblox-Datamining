-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local useStepRows = require(script.Parent.useStepRows).useStepRows

local function useTurnStepCounterViewModel(tbl1)
    local var1 = React.useContext(TurnWorkTelemetryContext)
    local num1 = #useStepRows(tbl1.segment)
    local key = tbl1.segment.key
    React.useLayoutEffect(function()
        if var1 ~= nil then
            var1.setSegmentStepCount(key, num1)
        end
        return function()
            if var1 ~= nil then
                var1.setSegmentStepCount(key, nil)
            end
        end
    end, { var1, key, num1 })
end

return useTurnStepCounterViewModel
