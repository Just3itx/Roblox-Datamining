-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _Corner = require(script.Parent.Corner)
local Edge = require(script.Parent.Edge)
local Geometry = require(script.Parent.Geometry)
local _Types = require(script.Parent.Types)

local module = {}

local function hiddenFractionPastEdge(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, left) -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = vector2_3 / 2

    if left == Edge.Left then
        return (var1.X - vector2.X) / vector2_3.X
    end

    return (vector2.X + var1.X - vector2_2.X) / vector2_3.X
end

function module.resolveEdge(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, arg1)
    local var1 = nil
    local minimumHiddenFraction = arg1.minimumHiddenFraction
    for _, value in arg1.edges do
        local var2 = hiddenFractionPastEdge(vector2, vector2_2, vector2_3, value)

        if minimumHiddenFraction < var2 then
            var1 = value
            minimumHiddenFraction = var2
        end
    end

    return var1
end

function module.target(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, arg1, left, num1: number): Vector2
    local var1 = Geometry.clampCenter(vector2, vector2_2, vector2_3)
    local var2 = vector2_3 / 2
    if left == Edge.Left then
        return Vector2.new(arg1.visiblePixels - var2.X - num1, var1.Y)
    end
    return Vector2.new(vector2_2.X + var2.X - arg1.visiblePixels + num1, var1.Y)
end

function module.clampCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2, arg1)
    local var1 = Geometry.centerLimits(vector2_2, vector2_3)
    if table.find(arg1.edges, Edge.Left) ~= nil then
        var1.left = -math.huge
    end
    if table.find(arg1.edges, Edge.Right) ~= nil then
        var1.right = math.huge
    end
    return Geometry.clampToLimits(vector2, var1)
end

local function stashedSpot(tbl1, tbl2, arg1, edge)
    local center = module.target(tbl2.center, tbl2.boundsSize, tbl2.windowSize, arg1, edge, tbl2.screenInset(edge))
    local var2 = Geometry.normalizedCenter(center, tbl2.boundsSize)
    return {
        center = center,
        corner = tbl1.corner,
        edge = edge,
        normalizedPosition = Vector2.new(if edge == Edge.Left then 0 else 1, var2.Y)
    }
end

local function allowedEdge(edge, arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    return if edge == nil or table.find(arg1.edges, edge) == nil then nil else edge
end

function module.follow(tbl1, arg1)
    local var1 = allowedEdge(tbl1.dock.edge, arg1)
    if var1 ~= nil then
        return module.target(tbl1.center, tbl1.boundsSize, tbl1.windowSize, arg1, var1, tbl1.screenInset(var1))
    end
    return module.clampCenter(tbl1.center, tbl1.boundsSize, tbl1.windowSize, arg1)
end

function module.release(tbl1, tbl2, arg1)
    local var1 = module.resolveEdge(tbl2.center, tbl2.boundsSize, tbl2.windowSize, arg1)
    if var1 == nil then
        return tbl1
    end
    return (stashedSpot(tbl1, tbl2, arg1, var1))
end

function module.rest(tbl1, tbl2, arg1)
    local var1 = allowedEdge(tbl2.dock.edge, arg1)
    if var1 == nil then
        return tbl1
    end
    return (stashedSpot(tbl1, tbl2, arg1, var1))
end

return module
