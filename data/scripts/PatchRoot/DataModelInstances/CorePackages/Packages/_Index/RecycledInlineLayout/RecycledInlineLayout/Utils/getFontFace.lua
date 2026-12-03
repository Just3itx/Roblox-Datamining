-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayoutParent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local Foundation = require(RecycledInlineLayoutParent.Foundation)

local function getFontFace(tbl1)
    return (Foundation.Utility.normalizeFontFace(tbl1 and tbl1.Font))
end

return getFontFace
