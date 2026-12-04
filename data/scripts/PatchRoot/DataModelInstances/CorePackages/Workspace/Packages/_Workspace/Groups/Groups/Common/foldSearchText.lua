-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function foldSearchText(str1: string): string
    if utf8.len(str1) == nil then
        return string.lower(str1)
    end
    return string.lower(utf8.nfdnormalize(str1))
end

return foldSearchText
