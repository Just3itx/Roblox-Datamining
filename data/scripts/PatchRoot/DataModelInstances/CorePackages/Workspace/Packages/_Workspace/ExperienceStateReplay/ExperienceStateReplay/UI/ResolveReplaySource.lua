-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local module = {}

function module.resolve(guid: string)
    if string.sub(guid, 1, 4) == "RWS;" then
        return {
            kind = "rws",
            dir = string.sub(guid, 5)
        }
    end

    if string.sub(guid, 1, 5) ~= "FILE;" then
        return { kind = "guid", guid = guid }
    end

    local str1 = string.sub(guid, 6)
    local dir, var2 = string.match(str1, "^(.*);(%-?%d+)$")
    local sliceCount = if var2 then tonumber(var2) else nil
    return if dir == nil or sliceCount == nil then {
        kind = "file",
        dir = dir or str1,
        sliceCount = nil
    } else { kind = "file", dir = dir, sliceCount = sliceCount }
end

return module
