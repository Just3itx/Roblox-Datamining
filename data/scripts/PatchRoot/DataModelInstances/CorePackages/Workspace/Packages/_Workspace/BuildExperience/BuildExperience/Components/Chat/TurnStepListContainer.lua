-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(BuildExperienceParent.React)

local TurnStepList = require(script.Parent.TurnStepList)
local useTurnStepListViewModel = require(script.Parent.useTurnStepListViewModel)

local function TurnStepListContainer(arg1)
    local var1 = useTurnStepListViewModel(arg1)

    return React.createElement(TurnStepList, { LayoutOrder = arg1.LayoutOrder, rows = var1.rows })
end

return TurnStepListContainer
