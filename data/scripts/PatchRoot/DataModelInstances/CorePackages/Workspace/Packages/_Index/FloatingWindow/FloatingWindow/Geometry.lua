-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Corner = require(script.Parent.Corner)

local module = {}

function module.hasPositiveSize(vector2: Vector2): boolean
    return vector2.X > 0 and vector2.Y > 0
end

function module.resolveCenter(uDim2: UDim2, vector2: Vector2): Vector2
    return Vector2.new(uDim2.X.Scale * vector2.X + uDim2.X.Offset, uDim2.Y.Scale * vector2.Y + uDim2.Y.Offset)
end

function module.centerLimits(vector2: Vector2, vector2_2: Vector2)
    local var1 = vector2_2 / 2
    return {
        left = var1.X,
        right = vector2.X - var1.X,
        top = var1.Y,
        bottom = vector2.Y - var1.Y
    }
end

local function clampAxis(num1: number, num2: number, num3: number): number -- Luacid: Inlined by compiler; 2 call sites recovered
    if num3 <= num2 then
        return (num2 + num3) / 2
    end
    return math.clamp(num1, num2, num3)
end

function module.clampToLimits(vector2: Vector2, tbl1): Vector2
    return Vector2.new(clampAxis(vector2.X, tbl1.left, tbl1.right), (clampAxis(vector2.Y, tbl1.top, tbl1.bottom)))
end

function module.clampCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2)
    return module.clampToLimits(vector2, module.centerLimits(vector2_2, vector2_3))
end

local function cornerFromSides(bool1: boolean, bool2: boolean) -- Luacid: Inlined by compiler; 2 call sites recovered
    return if bool1 then if bool2 then Corner.TopLeft else Corner.BottomLeft elseif bool2 then Corner.TopRight else Corner.BottomRight
end

local function isLeftCorner(arg1): boolean -- Luacid: Inlined by compiler; 3 call sites recovered
    return arg1 == Corner.TopLeft or arg1 == Corner.BottomLeft
end

local function isTopCorner(arg1): boolean -- Luacid: Inlined by compiler; 3 call sites recovered
    return arg1 == Corner.TopLeft or arg1 == Corner.TopRight
end

function module.nearestCorner(vector2: Vector2, vector2_2: Vector2)
    return cornerFromSides(vector2.X < vector2_2.X / 2, vector2.Y <= vector2_2.Y / 2)
end

function module.fixedAxisCorner(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, arg1)
    local var1 = module.nearestCorner(vector2, vector2_2)
    local var2 = module.centerLimits(vector2_2, vector2_3)
    local bool1 = var2.left < var2.right
    local bool2 = var2.top < var2.bottom
    local bool3 = isLeftCorner(if bool1 then var1 else arg1)

    if not bool2 then
        var1 = arg1
    end

    return cornerFromSides(bool3, (isTopCorner(var1)))
end

function module.cornerTarget(vector2: Vector2, vector2_2: Vector2, arg1)
    local var1 = module.centerLimits(vector2, vector2_2)
    local x = if isLeftCorner(arg1) then var1.left else var1.right
    local y = if isTopCorner(arg1) then var1.top else var1.bottom
    return module.clampToLimits(Vector2.new(x, y), var1)
end

function module.normalizedCenter(vector2: Vector2, vector2_2: Vector2): Vector2
    local x = math.clamp(vector2.X / vector2_2.X, 0, 1)
    local y = math.clamp(vector2.Y / vector2_2.Y, 0, 1)
    return Vector2.new(x, y)
end

function module.normalizedCornerPosition(arg1): Vector2
    local x = if isLeftCorner(arg1) then 0 else 1

    local y = if isTopCorner(arg1) then 0 else 1

    return Vector2.new(x, y)
end

return module
