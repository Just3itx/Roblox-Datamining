-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local StepActivityRow = require(script.Parent.StepActivityRow)
local _useTurnStepListViewModel = require(script.Parent.useTurnStepListViewModel)

local View = Foundation.View

local function TurnStepList(tbl1)
    if #tbl1.rows == 0 then
        return nil
    end

    local tbl2 = ({})
    for layoutOrder, row in tbl1.rows do
        local key = row.key
        tbl2[key] = React.createElement(StepActivityRow, {
            LayoutOrder = layoutOrder,
            index = row.index,
            title = row.title,
            body = row.body,
            isRunning = row.isRunning,
            isLast = row.isLast,
            isExpanded = row.isExpanded,
            onToggle = row.onToggle
        })
    end

    return React.createElement(View, {
        LayoutOrder = tbl1.LayoutOrder,
        tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
        testId = "TurnStepList"
    }, tbl2)
end

return TurnStepList
