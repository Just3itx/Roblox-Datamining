-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local HardBreak = require(RecycledInlineLayout.Definitions.HardBreak)

local function isElement(arg1)
    if arg1 == HardBreak then
        return true
    end
    if typeof(arg1) ~= "table" then
        return false
    end

    if not table.isfrozen(arg1) then
        return false
    end
    return (arg1.type == "Leaf" or arg1.type == "Span") and typeof(arg1.definition) == "table"
end

return isElement
