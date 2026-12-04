-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local useStepRows = require(script.Parent.useStepRows).useStepRows

local function useTurnStepListViewModel(tbl1)
    local var1 = useStepRows(tbl1.segment)
    local num1 = #var1
    local onRowCount = tbl1.onRowCount
    local key = tbl1.segment.key
    local openRows = tbl1.openRows
    local onToggleRow = tbl1.onToggleRow
    React.useLayoutEffect(function()
        if onRowCount ~= nil then
            onRowCount(key, num1)
        end
        return nil
    end, { onRowCount, key, num1 })

    local startIndex = tbl1.startIndex or 0
    local rows = {}
    for value, value2 in var1 do
        local isRunning = value2.isRunning == true
        local str1 = `{key}:{value2.key}`
        local tbl3 = {
            key = value2.key,
            index = startIndex + value,
            title = value2.title,
            body = if isRunning then nil else value2.body,
            isRunning = isRunning,
            isLast = tbl1.isLastList and value == num1,
            isExpanded = not (openRows == nil) and openRows[str1] == true,
            onToggle = 0
        }

        function tbl3.onToggle()
            if onToggleRow ~= nil then
                onToggleRow(str1)
            end
        end

        table.insert(rows, tbl3)
    end

    return { rows = rows }
end

return useTurnStepListViewModel
