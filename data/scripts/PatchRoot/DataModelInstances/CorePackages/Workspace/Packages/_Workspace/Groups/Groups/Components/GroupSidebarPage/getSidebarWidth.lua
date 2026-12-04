-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getSidebarWidth(num1: number): number
    return if num1 < 700 then 216 elseif num1 < 1140 then 256 else 288
end

return getSidebarWidth
