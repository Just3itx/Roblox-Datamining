-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:41:19Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _Types = require(script.Parent.Types)

local module = {}

function module.groupIntoRows(tbl1)
    local tbl2 = {}
    local tbl3 = {}
    for _, value in tbl1 do
        local tbl4 = tbl2[value.groupId]
        if tbl4 == nil then
            tbl4 = {}
            tbl2[value.groupId] = tbl4
            table.insert(tbl3, value.groupId)
        end
        table.insert(tbl4, value)
    end

    local result = {}
    for _, value in tbl3 do
        local var1 = tbl2[value]
        table.sort(var1, function(arg1, arg2): boolean
            if arg1.y == arg2.y then
                return arg1.x < arg2.x
            end

            return arg1.y < arg2.y
        end)

        local tbl4 = {}
        local huge = -math.huge
        for _, value2 in var1 do
            if value2.isCarousel and #tbl4 > 0 then
                table.insert(tbl4[#tbl4], value2)
            elseif value2.y > huge + value2.height / 2 then
                huge = value2.y
                table.insert(tbl4, { value2 })
            else
                table.insert(tbl4[#tbl4], value2)
            end
        end

        for _, value2 in tbl4 do
            table.sort(value2, function(arg1, arg2): boolean
                return arg1.x < arg2.x
            end)
            local tbl5 = {
                keys = {},
                top = math.huge,
                isFullyVisible = true,
                visibleHeight = 0
            }

            for _, value3 in value2 do
                table.insert(tbl5.keys, value3.key)
                tbl5.top = math.min(tbl5.top, value3.y)
                tbl5.visibleHeight = math.max(tbl5.visibleHeight, value3.visibleHeight)
                if value3.visibleHeight < value3.height - 1 then
                    tbl5.isFullyVisible = false
                end
            end
            table.insert(result, tbl5)
        end
    end

    table.sort(result, function(arg1, arg2): boolean
        return arg1.top < arg2.top
    end)
    return result
end

function module.pickRow(tbl1)
    local var1 = nil
    for _, value in tbl1 do
        if value.isFullyVisible then
            return value
        end
        if var1 == nil or value.visibleHeight > var1.visibleHeight then
            var1 = value
        end
    end

    return var1
end

function module.nextInRow(tbl1, str1: string?)
    if #tbl1 == 0 then
        return nil
    end

    local var1 = if str1 then table.find(tbl1, str1) else nil

    if var1 == nil then
        return tbl1[1]
    end

    return tbl1[var1 % #tbl1 + 1]
end

function module.chooseActiveKey(tbl1)
    if tbl1.inputMode ~= "Touch" then
        return nil, nil
    elseif tbl1.selectedKey then
        return tbl1.selectedKey, "Selected"
    else
        local row = tbl1.row
        if row == nil or #row == 0 then
            return nil, nil
        elseif tbl1.rowCurrentKey and table.find(row, tbl1.rowCurrentKey) then
            return tbl1.rowCurrentKey, "Row"
        end
        return row[1], "Row"
    end
end
return module
