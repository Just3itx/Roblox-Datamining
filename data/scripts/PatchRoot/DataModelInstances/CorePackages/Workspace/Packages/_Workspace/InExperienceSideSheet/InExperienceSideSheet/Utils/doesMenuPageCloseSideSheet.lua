-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = {
    ExitModalPage = true,
    LeaveGamePage = true,
    LeaveGameToHomePage = true,
    LeaveGameUpsellPage = true,
    ResetCharacter = true
}

return function(str1: string?): boolean
    return not (str1 == nil) and tbl1[str1] == true
end
