-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = ({})

local function warnOnce(str1: string)
    if not tbl1[str1] then
        tbl1[str1] = true
        warn(str1)
    end
end

return warnOnce
