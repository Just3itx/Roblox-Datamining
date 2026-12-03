-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)

local bool1 = not not _G.__DEV__

local var1 = (setmetatable({}, { __mode = "k" }))

local function warnUndeclared(definition, props)
    local inherit = definition.inherit
    for k in props do
        if definition.props[k] ~= nil or inherit and table.find(inherit, k) then
            continue
        end

        local tbl1 = var1[definition]
        if tbl1 == nil then
            tbl1 = {}
            var1[definition] = tbl1
        end
        if not tbl1[k] then
            tbl1[k] = true
            warn(`RecycledInlineLayout: {definition.name} has no prop "{k}", so it's ignored`)
        end
    end
end

local function splitKey(arg1)
    if arg1 == nil then
        return nil, table.freeze({})
    end
    local key = arg1.key
    if key == nil then
        return nil, table.freeze(table.clone(arg1))
    end
    local var2 = table.clone(arg1)
    var2.key = nil
    return tostring(key), table.freeze(var2)
end

return {
    createLeafElement = function(definition, arg1)
        local key, props = splitKey(arg1)
        if bool1 then
            warnUndeclared(definition, props)
        end
        return table.freeze({ type = "Leaf", definition = definition, key = key, props = props })
    end,
    createSpanElement = function(definition, arg1, tbl1)
        local key, props = splitKey(arg1)
        if bool1 then
            warnUndeclared(definition, props)
        end
        return table.freeze(
            {
                type = "Span",
                definition = definition,
                key = key,
                props = props,
                children = table.freeze(table.clone(tbl1 or {}))
            }
        )
    end
}
