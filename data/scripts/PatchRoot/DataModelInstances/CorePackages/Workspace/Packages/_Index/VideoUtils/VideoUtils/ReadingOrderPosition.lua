-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:11:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local module = {}

function module.getOffset(num1: number, num2: number, num3: number): number
    return num1 / num3 * num2
end

function module.get(num1: number, num2: number, num3: number, num4: number)
    return num1 + module.getOffset(num2, num3, num4)
end

return module
