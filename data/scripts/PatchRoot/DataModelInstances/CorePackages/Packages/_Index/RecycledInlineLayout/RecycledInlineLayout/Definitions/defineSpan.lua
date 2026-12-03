-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)
local _Types = require(RecycledInlineLayout.Types)
local Elements = require(RecycledInlineLayout.Definitions.Elements)

local function defineSpan(tbl1)
    local var1 = table.freeze({
        type = "SpanDefinition",
        name = tbl1.name,
        props = PropSpec.normalize(tbl1.name, tbl1.props or {}),
        inherit = table.freeze(table.clone(tbl1.inherit or {})),
        state = table.freeze(table.clone(tbl1.state or {})),
        decoration = tbl1.decoration
    })

    local function construct(arg1, tbl2)
        return Elements.createSpanElement(var1, arg1, tbl2)
    end

    return construct, var1
end

return defineSpan
