-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)

local function defineDecoration(tbl1)
    return table.freeze({ type = "DecorationDefinition", name = tbl1.name, view = tbl1.view })
end

return defineDecoration
