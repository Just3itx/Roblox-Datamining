-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:52:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
return function(bool1: boolean, bool2: boolean, num1: number)
    return {
        isGamepadVideo = bool1 and not bool2,
        isGamepadPlacement = bool1 and (not bool2 or num1 == 3)
    }
end
