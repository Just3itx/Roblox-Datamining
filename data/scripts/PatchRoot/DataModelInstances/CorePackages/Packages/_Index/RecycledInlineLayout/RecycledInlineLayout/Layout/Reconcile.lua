-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)
local _flatten = require(RecycledInlineLayout.Layout.flatten)

local function sameSpans(spans, spans2)
    if #spans ~= #spans2 then
        return false
    end
    for k, span in spans do
        local span2 = spans2[k]
        if span.key ~= span2.key or span.definition ~= span2.definition then
            return false
        end
    end
    return true
end

local function leafNeedsRelayout(arg1, arg2)
    if arg1.key ~= arg2.key or arg1.definition ~= arg2.definition or not sameSpans(arg1.spans, arg2.spans) then
        return true
    end
    for k, prop in arg2.definition.props do
        if prop.layout ~= "none" and not prop.equals(arg1.props[k], arg2.props[k]) then
            return true
        end
    end
    return false
end

local function needsRelayout(tbl1, tbl2)
    if #tbl1 ~= #tbl2 then
        return true
    end
    for value, value2 in tbl2 do
        local var1 = tbl1[value]
        if value2.type ~= var1.type then
            return true
        end
        if value2.type == "Leaf" and leafNeedsRelayout(var1, value2) then
            return true
        end
    end
    return false
end

local function propsMatch(props, props2, props3)
    for k, prop in props do
        if prop.delivery == "callback" then
            if props2[k] == nil ~= (props3[k] == nil) then
                return false
            end
        elseif not prop.equals(props2[k], props3[k]) then
            return false
        end
    end
    return true
end

return {
    needsRelayout = needsRelayout,
    sameContent = function(tbl1, tbl2)
        if needsRelayout(tbl1, tbl2) then
            return false
        end
        for value, value2 in tbl2 do
            if value2.type ~= "Leaf" then
                continue
            end
            local var1 = tbl1[value]
            if not propsMatch(value2.definition.props, var1.props, value2.props) then
                return false
            end
            for k, span in value2.spans do
                local span2 = var1.spans[k]

                if span2.props ~= span.props and not propsMatch(span.definition.props, span2.props, span.props) then
                    return false
                end
            end
        end

        return true
    end,
    rebind = function(arg1, tbl1)
        local tbl2 = {}
        local tbl3 = {}
        for _, value in tbl1 do
            if value.type ~= "Leaf" then
                continue
            end
            tbl2[value.key] = value
            for _, span in value.spans do
                tbl3[span.key] = span
            end
        end

        local fragments = table.create(#arg1.fragments)
        for k, fragment in arg1.fragments do
            local var2 = tbl2[fragment.leafKey]

            assert(
                var2 ~= nil,
                `Reconcile.rebind: no Leaf for Fragment {fragment.key}; a merged layout can't be rebound`
            )
            local props = table.clone(var2.props)
            for k2, prop in var2.definition.props do
                if prop.layout == "split" then
                    props[k2] = fragment.props[k2]
                end
            end
            local var4 = table.clone(fragment)
            var4.props = props
            var4.spans = var2.spans
            fragments[k] = var4
        end

        local decorations = table.create(#arg1.decorations)
        for k, decoration in arg1.decorations do
            local var3 = table.clone(decoration)
            var3.span = tbl3[decoration.span.key]
            decorations[k] = var3
        end

        return {
            fragments = fragments,
            decorations = decorations,
            height = arg1.height,
            contentWidth = arg1.contentWidth,
            wrapped = arg1.wrapped,
            naturalWidth = arg1.naturalWidth
        }
    end
}
