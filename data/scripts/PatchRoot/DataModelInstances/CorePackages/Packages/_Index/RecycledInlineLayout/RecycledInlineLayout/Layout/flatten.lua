-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)
local isElement = require(RecycledInlineLayout.Definitions.isElement)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)

local function inheritProps(arg1, spans)
    local var1 = table.clone(arg1.props)
    for i = #spans, 1, -1 do
        local span = spans[i]
        for _, value in span.definition.inherit do
            if var1[value] == nil and arg1.definition.props[value] ~= nil then
                var1[value] = span.props[value]
            end
        end
    end
    return var1
end

local function resolveLayoutProps(definition, arg1, arg2)
    for k, prop in definition.props do
        if prop.layout ~= "none" and arg1[k] ~= nil then
            arg1[k] = arg2(arg1[k])
        end
    end
end

local function flatten(tbl1, arg1)
    local result = {}

    local function visit(tbl2, str1: string?, spans)
        for value, value2 in tbl2 do
            if not isElement(value2) then
                local str2 = if str1 then `{str1}.{value}` else tostring(value)
                warnOnce(
                    `RecycledInlineLayout: element {str2} isn't a RecycledInlineLayout Element, so it's skipped. Build Elements with its Leaf and Span constructors, such as Text and Link: the old InlineLayout's elements can't be mixed in.`
                )
            elseif value2.type == "HardBreak" then
                table.insert(result, value2)
            else
                local var1 = value2.key or tostring(value)
                if str1 then
                    var1 = `{str1}.{var1}`
                end

                if value2.type == "Span" then
                    local var2 = table.clone(spans)
                    table.insert(var2, table.freeze({ key = var1, definition = value2.definition, props = value2.props }))
                    visit(value2.children, var1, var2)
                else
                    local props = inheritProps(value2, spans)
                    resolveLayoutProps(value2.definition, props, arg1)
                    table.insert(result, { type = "Leaf", key = var1, definition = value2.definition, props = props, spans = spans })
                end
            end
        end
    end

    visit(tbl1, nil, {})
    return result
end

return flatten
