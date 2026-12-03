-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
return function(arg1): string
    local success, result = pcall(function()
        return arg1:GetRobloxArchitecture()
    end)
    return if success and type(result) == "string" and result ~= "" then "/" .. result else ""
end
