-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function deepEqual(arg1, arg2)
    if arg1 == arg2 then
        return true
    end
    if type(arg1) ~= "table" or type(arg2) ~= "table" then
        return false
    end
    for value, value2 in arg1 do
        if not deepEqual(value2, arg2[value]) then
            return false
        end
    end
    for value in arg2 do
        if arg1[value] == nil then
            return false
        end
    end
    return true
end

return deepEqual
