-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
local _Types = require(RecycledInlineLayout.Types)

local var1 = (setmetatable({}, { __mode = "k" }))

local function styleNames(definition)
    local tbl1 = var1[definition]
    if tbl1 == nil then
        tbl1 = {}
        for k, prop in definition.props do
            if prop.layout == "none" and prop.delivery == "binding" then
                table.insert(tbl1, k)
            end
        end
        table.sort(tbl1)
        var1[definition] = tbl1
    end
    return tbl1
end

local function runKind(tbl1)
    local var2 = nil
    for _, value in styleNames(tbl1.leaf.definition) do
        local var3 = Reactive.kindOf(tbl1.props[value])
        if var3 == nil then
            continue
        end

        if var2 ~= nil and var2 ~= var3 then
            return false
        end

        var2 = var3
    end

    return var2
end

local function canJoin(tbl1, tbl2, merge, arg1, arg2)
    if tbl2.leaf.definition ~= tbl1.leaf.definition
        or tbl2.props.testId ~= nil
        or not merge.canMerge(tbl2.props)
        or merge.labelKey(tbl2.props) ~= arg1
    then
        return false, arg2
    else
        local var2 = runKind(tbl2)
        if var2 == false or arg2 ~= nil and var2 ~= nil and var2 ~= arg2 then
            return false, arg2
        else
            local bool1 = true

            if arg2 ~= nil then
                return bool1, arg2
            end

            return bool1, var2
        end
    end
end

local function allShare(members, sharedOnly)
    local props = members[1].leaf.definition.props
    for _, value in sharedOnly do
        local prop = members[1].props[value]
        for i = 2, #members do
            local prop2 = members[i].props[value]
            if Reactive.kindOf(prop) ~= nil or Reactive.kindOf(prop2) ~= nil then
                if not rawequal(prop, prop2) then
                    return false
                end
            elseif not props[value].equals(prop, prop2) then
                return false
            end
        end
    end
    return true
end

local function snapshot(props, tbl1) -- Luacid: Inlined by compiler; 1 call site recovered
    local var2 = table.clone(props)
    for _, value in tbl1 do
        var2[value] = Reactive.peek(var2[value])
    end
    return var2
end

local function combine(members, merge, arg1, arg2)
    local member = members[1]
    local var2 = styleNames(member.leaf.definition)
    local var3 = table.create(#members)
    local num1 = 0
    local maxY = 0
    for k, member2 in members do
        var3[k] = snapshot(member2.props, var2)
        num1 += member2.size.X
        maxY = math.max(maxY, member2.size.Y)
    end
    local var4 = merge.base(var3)

    local sharedOnly = merge.sharedOnly
    local tbl1 = ({})
    if sharedOnly ~= nil then
        local bool1 = allShare(members, sharedOnly)
        for _, value in sharedOnly do
            if bool1 then
                tbl1[value] = true
            else
                var4[value] = nil
            end
        end
    end
    local props = table.clone(var4)

    local tbl2 = ({})
    local tbl3 = {}
    for _, value in var2 do
        local prop = member.props[value]
        local bool1 = true
        for i = 2, #members do
            if not rawequal(members[i].props[value], prop) then
                bool1 = false
                break
            end
        end

        if tbl1[value] then
            bool1 = true
        elseif sharedOnly ~= nil and table.find(sharedOnly, value) ~= nil then
            bool1 = false
        end

        if bool1 and (Reactive.kindOf(prop) == nil or merge.label.props[value] ~= nil) then
            if Reactive.kindOf(prop) ~= nil then
                props[value] = prop
            end
        else
            for k, member2 in members do
                local prop2 = member2.props[value]
                if Reactive.kindOf(prop2) ~= nil then
                    tbl2[k] = tbl2[k] or {}
                    tbl2[k][value] = true
                    tbl3[`{k}.{value}`] = prop2
                end
            end
        end
    end

    local function build(tbl4): string
        local var6 = table.create(#members)
        for value, value2 in var3 do
            if tbl4 ~= nil and tbl2[value] ~= nil then
                value2 = table.clone(value2)
                for value3 in tbl2[value] do
                    value2[value3] = tbl4[`{value}.{value3}`]
                end
            end
            var6[value] = merge.markup(value2, var4)
        end
        return table.concat(var6)
    end

    local var6 = table.clone(var4)
    local var7 = table.create(#members)
    for value, value2 in var3 do
        var7[value] = merge.markup(value2, var4)
    end
    var6.Markup = table.concat(var7)

    local var8 = merge.label.measure(var6, arg1)
    props.Markup = if next(tbl3) ~= nil then Reactive.combine(arg2, tbl3, build) else var6.Markup

    return {
        leaf = {
            type = "Leaf",
            key = `{member.leaf.key}~merged`,
            definition = merge.label,
            props = props,
            spans = {}
        },
        props = props,
        size = Vector2.new(math.max(num1, var8.X), maxY),
        index = member.index,
        members = members,
        membersWidth = num1
    }
end

local function mergeRow(tbl1, arg1)
    local num1 = 1
    local tbl2 = {}

    while true do
        if not (num1 <= #tbl1) then
            return tbl2
        end

        local var2 = tbl1[num1]
        local merge = var2.leaf.definition.merge

        local var3 = nil
        local var4 = not (merge == nil) and runKind(var2)
        local var5

        if merge == nil or var4 == false or var2.props.testId ~= nil or not merge.canMerge(var2.props) then
            var4 = var3
            var5 = num1
        else
            local var6 = merge.labelKey(var2.props)
            var5 = num1

            while num1 < #tbl1 do
                local bool1, var7 = canJoin(var2, tbl1[num1 + 1], merge, var6, var4)
                if not bool1 then
                    break
                end

                num1 += 1
                var4 = var7
            end
        end
        if var5 < num1 then
            table.insert(tbl2, (combine(table.move(tbl1, var5, num1, 1, {}), merge, arg1, var4)))
        else
            table.insert(tbl2, var2)
        end
        num1 += 1
    end
end
return mergeRow
