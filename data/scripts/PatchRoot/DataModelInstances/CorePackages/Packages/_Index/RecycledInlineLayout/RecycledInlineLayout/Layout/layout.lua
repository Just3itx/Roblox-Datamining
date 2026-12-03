-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)
local _flatten = require(RecycledInlineLayout.Layout.flatten)
local merge = require(RecycledInlineLayout.Layout.merge)

local function sizeOf(arg1, arg2, arg3) -- Luacid: Inlined by compiler; 3 call sites recovered
    local definition = arg1.definition
    if definition.split == nil and arg3.reportedSize ~= nil then
        local var1 = arg3.reportedSize(arg1.key, arg2)
        if var1 ~= nil then
            return var1
        end
    end
    return definition.measure(arg2, arg3)
end

local function closeRow(tbl1, arg1)
    local num1 = 0
    for _, value in tbl1.pending do
        num1 += value.size.X
    end
    tbl1.rawWidth = num1
    local var1 = tbl1.pending[#tbl1.pending]
    if var1 ~= nil and var1.leaf.definition.trimEnd ~= nil then
        local props = var1.leaf.definition.trimEnd(var1.props)
        if props ~= var1.props then
            var1.props = props
            var1.size = sizeOf(var1.leaf, props, arg1)
        end
    end
    local num2 = 0
    local maxY = 0
    for _, value in tbl1.pending do
        num2 += value.size.X
        maxY = math.max(maxY, value.size.Y)
    end
    tbl1.width = num2
    tbl1.height = maxY
end

local function alignOffset(horizontalAlignment, num1: number, width: number): number -- Luacid: Inlined by compiler; 1 call site recovered
    if horizontalAlignment == Enum.HorizontalAlignment.Center then
        return (num1 - width) / 2
    end

    if horizontalAlignment == Enum.HorizontalAlignment.Right then
        return num1 - width
    end

    return 0
end

local function breakIntoRows(tbl1, num1: number, arg1)
    local rows = {}
    local tbl3 = {
        pending = {},
        width = 0,
        height = 0,
        rawWidth = 0
    }
    local bool1 = false
    local num2 = num1
    local bool2 = false
    local num3 = 0
    local num4 = #tbl1 * 16 + 1000

    local function flushRow(bool3: boolean)
        closeRow(tbl3, arg1)
        table.insert(rows, tbl3)
        tbl3 = {
            pending = {},
            width = 0,
            height = 0,
            rawWidth = 0
        }
        num2 = num1
        bool2 = bool3
        bool1 = bool1 or bool3
    end

    local function push(leaf, props, vector2: Vector2, index: number) -- Luacid: unused: defined but never referenced
        table.insert(tbl3.pending, { leaf = leaf, props = props, size = vector2, index = index })
        num2 -= vector2.X
    end

    for _, leaf in tbl1 do
        if leaf.type == "HardBreak" then
            flushRow(false)
        else
            local definition = leaf.definition
            local props = leaf.props
            local num5 = 0
            local var1, var2

            while props ~= nil and num3 < num4 do
                num3 += 1
                local var3

                if #tbl3.pending == 0 and bool2 and definition.trimStart ~= nil then
                    var3 = definition.trimStart(props)
                    if var3 == nil then
                        break
                    end
                else
                    var3 = props
                end

                local size = sizeOf(leaf, var3, arg1)

                if size.X <= num2 then
                    local index = num5 + 1
                    table.insert(tbl3.pending, { leaf = leaf, props = var3, size = size, index = index })
                    local x = size.X
                    num2 -= x
                    break
                end

                local bool3 = false

                if definition.split ~= nil then
                    var1, props = definition.split(var3, num2, false, arg1)
                    var2 = definition.measure(var1, arg1)
                    bool3 = props ~= nil and var2.X <= num2
                end

                if bool3 then
                    num5 += 1
                    table.insert(tbl3.pending, { leaf = leaf, props = var1, size = var2, index = num5 })
                    local x = var2.X
                    num2 -= x

                    flushRow(true)
                else
                    if #tbl3.pending == 0 then
                        if definition.split == nil or not definition.canForceSplit then
                            props = nil
                        else
                            var3, props = definition.split(var3, num2, true, arg1)
                        end
                        num5 += 1
                        local var4 = sizeOf(leaf, var3, arg1)
                        table.insert(tbl3.pending, { leaf = leaf, props = var3, size = var4, index = num5 })
                        local x = var4.X
                        num2 -= x
                    else
                        props = var3
                    end

                    flushRow(true)
                end
            end
        end
    end

    if #tbl3.pending > 0 then
        closeRow(tbl3, arg1)
        table.insert(rows, tbl3)
    end
    return { rows = rows, wrapped = bool1 }
end

local function layout(tbl1, num1: number, arg1, arg2)
    local horizontalAlignment = arg1.HorizontalAlignment or Enum.HorizontalAlignment.Left
    local verticalPadding = arg1.VerticalPadding or 0
    local tbl2 = not (num1 > 0) and {
        rows = {},
        wrapped = false
    } or breakIntoRows(tbl1, num1, arg2)
    local rows = tbl2.rows
    if arg1.mergeText then
        for _, row in rows do
            row.pending = merge(row.pending, arg2)
            local num2 = 0
            for _, value in row.pending do
                num2 += value.size.X
            end
            row.width = num2
        end
    end
    local num2 = 0
    local num3 = 0
    for _, row in rows do
        num2 = math.max(num2, row.width)
        num3 = math.max(num3, row.rawWidth)
    end

    if arg1.fitContent then
        num1 = num2
    end
    local fragments = {}

    local tbl4 = {}
    local tbl5 = {}
    local y = 0

    for k, row in rows do
        if k > 1 then
            y += verticalPadding
        end
        local x = alignOffset(horizontalAlignment, num1, row.width)
        local tbl6 = ({})
        local tbl7 = {}

        for _, value in row.pending do
            local vector2 = Vector2.new(x, y + (row.height - value.size.Y) / 2)
            table.insert(fragments, {
                key = `{value.leaf.key}#{value.index}`,
                leafKey = value.leaf.key,
                definition = value.leaf.definition,
                props = value.props,
                spans = value.leaf.spans,
                position = vector2,
                size = value.size
            })

            local var1 = value.members or { value }
            local var2 = if value.members then value.size.X / math.max(value.membersWidth or 1, 1) else 1
            local num4 = x

            for _, value2 in var1 do
                local var3 = value2.size.X * var2
                for _, span in value2.leaf.spans do
                    if span.definition.decoration == nil then
                        continue
                    end

                    local var4 = tbl6[span.key]
                    if var4 == nil then
                        local key = span.key
                        tbl6[key] = {
                            minX = x,
                            maxX = x + var3
                        }
                        table.insert(tbl7, span)
                    else
                        var4.maxX = x + var3
                    end
                end
                x += var3
            end
            x = num4 + value.size.X
        end

        for _, span in tbl7 do
            local var1 = tbl6[span.key]
            local tbl8 = tbl4[span.key]
            if tbl8 == nil then
                tbl8 = {
                    span = span,
                    rows = {}
                }
                tbl4[span.key] = tbl8
                table.insert(tbl5, span.key)
            end
            table.insert(tbl8.rows, { position = Vector2.new(var1.minX, y), size = Vector2.new(var1.maxX - var1.minX, row.height) })
        end

        y += row.height
    end

    local decorations = {}
    for _, key in tbl5 do
        local var1 = tbl4[key]
        local decoration = var1.span.definition.decoration
        local huge = math.huge
        local huge2 = math.huge
        local huge3 = -math.huge
        local huge4 = -math.huge
        for _, row in var1.rows do
            huge = math.min(huge, row.position.X)
            huge2 = math.min(huge2, row.position.Y)
            huge3 = math.max(huge3, row.position.X + row.size.X)
            huge4 = math.max(huge4, row.position.Y + row.size.Y)
        end
        local vector2 = Vector2.new(huge, huge2)
        local var2 = table.create(#var1.rows)
        for k, row in var1.rows do
            local tbl7 = {
                position = row.position - vector2,
                size = row.size
            }
            var2[k] = tbl7
        end
        table.insert(decorations, {
            key = key,
            span = var1.span,
            definition = decoration,
            position = vector2,
            size = Vector2.new(huge3 - huge, huge4 - huge2),
            rows = var2
        })
    end

    return {
        fragments = fragments,
        decorations = decorations,
        height = y,
        contentWidth = num2,
        wrapped = tbl2.wrapped,
        naturalWidth = num3
    }
end

return layout
