-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:21:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function fadeOpacity(num1: number, num2: number): number -- Luacid: Inlined by compiler; 2 call sites recovered
    return math.clamp(num1, 0, 1) ^ num2
end

local function buildTransparencySequence(func1: (...any) -> (...any)): NumberSequence
    local keypoints = {}
    for i = 0, 19 do
        local num1 = i / 19
        table.insert(keypoints, NumberSequenceKeypoint.new(num1, 1 - func1(num1)))
    end
    return NumberSequence.new(keypoints)
end

local function resolveExponent(num1: number?, num2: number): number -- Luacid: Inlined by compiler; 2 call sites recovered
    return if num1 == nil or num1 ~= num1 or num1 <= 0 or num1 == math.huge then num2 else num1
end

local function getSduiFullBleedHeroFades(num1: number?, num2: number?)
    local num3 = resolveExponent(num1, 2.5)
    local num4 = resolveExponent(num2, 1.5)

    return {
        bottomFadeTransparency = buildTransparencySequence(function(num5: number): number
            return fadeOpacity(num5, num3)
        end),
        cornerScrimTransparency = buildTransparencySequence(function(num5: number): number
            return fadeOpacity(1 - num5, num4)
        end)
    }
end

return getSduiFullBleedHeroFades
