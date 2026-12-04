-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local _React = require(BuildExperienceParent.React)

local useTurnStepCounterViewModel = require(script.Parent.useTurnStepCounterViewModel)

local function TurnStepCounter(arg1)
    useTurnStepCounterViewModel(arg1)
    return nil
end

return TurnStepCounter
