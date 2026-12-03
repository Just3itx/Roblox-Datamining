-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Behaviors = require(script.Parent.Behaviors)
local _Corner = require(script.Parent.Corner)
local Geometry = require(script.Parent.Geometry)
local _Stash = require(script.Parent.Stash)

local function freeSpot(vector2: Vector2, vector2_2: Vector2) -- Luacid: Inlined by compiler; 2 call sites recovered
    return {
        center = vector2,
        normalizedPosition = Geometry.normalizedCenter(vector2, vector2_2)
    }
end

local function cornerSpot(corner, vector2: Vector2, vector2_2: Vector2) -- Luacid: Inlined by compiler; 2 call sites recovered
    return {
        center = Geometry.cornerTarget(vector2, vector2_2, corner),
        corner = corner,
        normalizedPosition = Geometry.normalizedCornerPosition(corner)
    }
end

local function cornerFor(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    return arg1.dock.corner or Geometry.nearestCorner(arg1.center, arg1.boundsSize)
end

return {
    [Behaviors.Contained] = {
        animateRelease = false,
        release = function(arg1)
            return freeSpot(Geometry.clampCenter(arg1.center, arg1.boundsSize, arg1.windowSize), arg1.boundsSize)
        end,
        rest = function(arg1)
            return freeSpot(Geometry.clampCenter(arg1.desiredCenter, arg1.boundsSize, arg1.windowSize), arg1.boundsSize)
        end
    },
    [Behaviors.CornerDock] = {
        animateRelease = true,
        release = function(arg1)
            return cornerSpot(
                Geometry.fixedAxisCorner(arg1.center, arg1.boundsSize, arg1.windowSize, (cornerFor(arg1))),
                arg1.boundsSize,
                arg1.windowSize
            )
        end,
        rest = function(arg1)
            return cornerSpot(cornerFor(arg1), arg1.boundsSize, arg1.windowSize)
        end
    }
}
