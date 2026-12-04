-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getSeededPymkConfigKey(str1: string, str2: string): string
    return `SeededPymk-{str1}-{str2}`
end

return getSeededPymkConfigKey
