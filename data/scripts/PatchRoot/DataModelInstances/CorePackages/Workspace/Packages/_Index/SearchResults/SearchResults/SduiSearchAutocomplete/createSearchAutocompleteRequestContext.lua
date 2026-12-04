-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)

local function createSearchAutocompleteRequestContext(str1: string, str2: string, func1: (...any) -> (...any))
    local searchAutocompleteConfigKey = getSearchAutocompleteConfigKey(str1)
    local function isResponseCurrent()
        local bool1, var1, var2 = func1()
        return bool1 and var1 == str1 and var2 == str2 and getSearchAutocompleteConfigKey(str1) == searchAutocompleteConfigKey
    end

    return searchAutocompleteConfigKey, isResponseCurrent
end

return createSearchAutocompleteRequestContext
