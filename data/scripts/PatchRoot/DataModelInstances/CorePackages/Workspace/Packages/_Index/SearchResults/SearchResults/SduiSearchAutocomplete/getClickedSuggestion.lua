-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getClickedSuggestion(tbl1, func1: (...any) -> (...any), prefix: string, searchQuery: string, num1: number)
    if tbl1 == nil or tbl1.prefix ~= prefix then
        return nil
    end
    local var1 = func1(tbl1)
    if var1 == nil then
        return nil
    end
    local entry = var1.entries[num1]
    return if entry == nil or entry.searchQuery ~= searchQuery then nil else {
        entries = var1.entries,
        entry = entry
    }
end
return getClickedSuggestion
