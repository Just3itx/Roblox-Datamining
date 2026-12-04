-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local HttpService = game:GetService("HttpService")

local var1 = nil

local module = {}

function module.Get(_)
    if var1 == nil then
        var1 = HttpService:GenerateGUID(false)
    end
    return var1
end

function module.Refresh(_)
    local str1 = HttpService:GenerateGUID(false)
    var1 = str1
    return str1
end

return module
