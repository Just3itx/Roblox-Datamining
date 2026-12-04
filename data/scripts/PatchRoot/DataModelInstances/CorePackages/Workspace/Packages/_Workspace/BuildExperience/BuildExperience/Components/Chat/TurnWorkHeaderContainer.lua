-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(BuildExperienceParent.React)

local TurnWorkHeader = require(script.Parent.TurnWorkHeader)
local useTurnWorkHeaderViewModel = require(script.Parent.useTurnWorkHeaderViewModel)

local function TurnWorkHeaderContainer(arg1)
    local var1 = useTurnWorkHeaderViewModel(arg1)
    return React.createElement(TurnWorkHeader, {
        LayoutOrder = arg1.LayoutOrder,
        text = var1.text,
        isExpanded = arg1.isExpanded,
        onActivated = arg1.onActivated,
        summaryRef = arg1.summaryRef
    })
end

return TurnWorkHeaderContainer
