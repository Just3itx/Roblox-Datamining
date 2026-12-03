-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)
local _Types = require(RecycledInlineLayout.Types)
local Elements = require(RecycledInlineLayout.Definitions.Elements)
local pools = require(RecycledInlineLayout.Definitions.pools)

local function defineLeaf(tbl1)
    assert(type(tbl1.measure) == "function", `{tbl1.name}: measure is required`)
    local props = PropSpec.normalize(tbl1.name, tbl1.props)
    for value, value2 in props do
        assert(value2.layout ~= "split" or tbl1.split ~= nil, `{tbl1.name}.{value}: a split prop needs split`)
    end

    local var2 = table.freeze({
        type = "LeafDefinition",
        name = tbl1.name,
        view = tbl1.view,
        props = props,
        measure = tbl1.measure,
        split = tbl1.split,
        canForceSplit = tbl1.canForceSplit == true,
        trimStart = tbl1.trimStart,
        trimEnd = tbl1.trimEnd,
        merge = tbl1.merge,
        pool = tbl1.pool
    })
    if tbl1.pool ~= nil then
        pools.register(var2)
    end

    local function construct(arg1)
        return Elements.createLeafElement(var2, arg1)
    end

    return construct, var2
end

return defineLeaf
