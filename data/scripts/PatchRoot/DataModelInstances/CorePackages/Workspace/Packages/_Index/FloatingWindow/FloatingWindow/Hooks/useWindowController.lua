-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent

local React = require(scriptParentParentParent.React)
local ReactOtter = require(scriptParentParentParent.ReactOtter)

local Behaviors = require(scriptParentParent.Behaviors)
local _Corner = require(scriptParentParent.Corner)
local Edge = require(scriptParentParent.Edge)
local Geometry = require(scriptParentParent.Geometry)
local PlacementKind = require(scriptParentParent.PlacementKind)
local Snap = require(scriptParentParent.Snap)
local Stash = require(scriptParentParent.Stash)
local _Types = require(scriptParentParent.Types)

local uDim2 = UDim2.fromScale(0.5, 0.5)

local tbl1 = {
    edges = { Edge.Left, Edge.Right },
    minimumHiddenFraction = 0.25,
    visiblePixels = 28
}

local tbl2 = { dampingRatio = 1, frequency = 4 }

local function toVector2(tbl3): Vector2
    return Vector2.new(tbl3.x, tbl3.y)
end

local function screenInsetOn(current, left) -- Luacid: Inlined by compiler; 1 call site recovered
    local currentParent = current.Parent
    local var1 = current.AbsolutePosition.X - currentParent.AbsolutePosition.X

    if left == Edge.Left then
        return var1
    end

    return currentParent.AbsoluteSize.X - current.AbsoluteSize.X - var1
end

local function toPlacement(corner, edge)
    if edge ~= nil then
        return {
            kind = PlacementKind.Stashed,
            edge = edge
        }
    end

    if corner == nil then
        return {
            kind = PlacementKind.Free
        }
    end

    return {
        kind = PlacementKind.CornerDocked,
        corner = corner
    }
end

local function useWindowController(arg1)
    local var1 = arg1.behavior or Behaviors.Contained
    local var2 = if arg1.enableStash and arg1.draggable ~= false then arg1.stashOptions or tbl1 else nil
    local dragThreshold = arg1.dragThreshold or 25

    local boundsRef = React.useRef(nil)
    local windowRef = React.useRef(nil)
    local initialized, var6 = React.useState(false)
    local var7 = React.useRef({})
    local var8 = React.useRef("Idle")
    local var9 = React.useRef(Vector2.zero)
    local var10 = React.useRef(Vector2.zero)

    local var11 = React.useRef(nil)
    local var12 = React.useRef(false)
    local var13 = React.useRef(arg1.onPlacementChanged)
    var13.current = arg1.onPlacementChanged

    local var14 = React.useRef(false)
    local function setDock(corner, edge)
        local current = var7.current
        if var14.current and current.corner == corner and current.edge == edge then
            return
        end
        var14.current = true
        var7.current = { corner = corner, edge = edge }
        local current2 = var13.current
        if current2 ~= nil then
            current2((toPlacement(corner, edge)))
        end
    end

    local var15 = React.useCallback(function()
        var12.current = false
    end, {})

    local var16, var17 = React.useBinding(Vector2.zero)
    local var18 = React.useCallback(function(tbl3)
        var17(toVector2(tbl3))
    end, {})
    local var19 = ReactOtter.useMotor({ x = 0, y = 0 }, var18, var15)
    local position = React.useMemo(function()
        return var16:map(function(vector2: Vector2): UDim2
            return UDim2.fromOffset(vector2.X, vector2.Y)
        end)
    end, { var16 })

    local var21 = React.useCallback(function(vector2: Vector2)
        var17(vector2)
        var19({ x = ReactOtter.instant(vector2.X), y = ReactOtter.instant(vector2.Y) })
    end, {})

    local function moveTo(arg2, bool1: boolean) -- Luacid: Inlined by compiler; 3 call sites recovered
        setDock(arg2.corner, arg2.edge)
        if not bool1 then
            var21(arg2.center)

            return
        end

        var12.current = true
        var19({ x = ReactOtter.spring(arg2.center.X, tbl2), y = ReactOtter.spring(arg2.center.Y, tbl2) })
    end

    local function jumpTo(arg2) -- Luacid: unused: defined but never referenced
        moveTo(arg2, false)
    end

    local function animateTo(arg2) -- Luacid: Inlined by compiler; 3 call sites recovered
        moveTo(arg2, true)
    end

    local function placeFor(vector2: Vector2)
        local current = boundsRef.current
        return {
            center = vector2,
            desiredCenter = var11.current,
            boundsSize = current.AbsoluteSize,
            windowSize = windowRef.current.AbsoluteSize,
            dock = var7.current,
            screenInset = function(left)
                return screenInsetOn(current, left)
            end
        }
    end

    local var22 = React.useCallback(function()
        local absoluteSize = boundsRef.current.AbsoluteSize
        local absoluteSize2 = windowRef.current.AbsoluteSize
        if not (Geometry.hasPositiveSize(absoluteSize) and Geometry.hasPositiveSize(absoluteSize2)) then
            return
        end

        local bool1 = var11.current == nil
        if bool1 then
            var11.current = Geometry.resolveCenter(arg1.initialCenter or uDim2, absoluteSize)
        elseif var8.current ~= "Idle" then
            return
        end

        local var22 = if bool1 then var11.current else var16:getValue()
        local tbl3 = placeFor(var22)
        local var23 = Snap[var1].rest(tbl3)
        if var2 ~= nil then
            var23 = Stash.rest(var23, tbl3, var2)
        end
        if var12.current then
            animateTo(var23)
        else
            moveTo(var23, false)
        end

        if bool1 then
            var6(true)
        end
    end, { var1, arg1.initialCenter, var2 })
    local var23 = React.useRef(var22)
    var23.current = var22

    React.useLayoutEffect(function()
        var22()
    end, { var22 })

    React.useLayoutEffect(function()
        if var8.current == "Idle" then
            return
        end
        var8.current = "Idle"
        var23.current()
    end, { arg1.draggable, arg1.dragInputTarget })

    local onDragContinue = React.useCallback(function(_, vector2: Vector2)
        local var24 = vector2 - var9.current
        local magnitude = var24.Magnitude
        if var8.current == "Pressed" and magnitude <= dragThreshold then
            return nil
        end
        var8.current = "Dragging"

        local num1 = math.max(magnitude - dragThreshold, 0)
        local var25 = if magnitude > 0 then var24.Unit * num1 else Vector2.zero
        local current = var10.current + var25
        var11.current = current
        local tbl3 = placeFor(current)
        local var27 = if var2 ~= nil then Stash.follow(tbl3, var2) else Geometry.clampCenter(tbl3.center, tbl3.boundsSize, tbl3.windowSize)
        var21(var27)
        return var27
    end, { dragThreshold, var2 })

    local onDragStart = React.useCallback(function(_, vector2: Vector2)
        var12.current = false
        local current = var16:getValue()
        var21(current)
        var9.current = vector2
        var10.current = current
        var8.current = "Pressed"
    end, {})

    return {
        boundsRef = boundsRef,
        initialized = initialized,
        onDragContinue = onDragContinue,
        onDragEnd = React.useCallback(function(_, vector2: Vector2)
            local var26 = onDragContinue(nil, vector2)
            var8.current = "Idle"
            local var27 = Snap[var1]

            if var26 == nil then
                local bool1 = var7.current.edge ~= nil
                animateTo((var27.rest((placeFor(var10.current)))))
                if not bool1 and arg1.onActivated ~= nil then
                    arg1.onActivated()
                end
                return
            end

            local tbl3 = placeFor(var26)
            local var28 = var27.release(tbl3)
            if var2 ~= nil then
                var28 = Stash.release(var28, tbl3, var2)
            end
            if var28.edge ~= nil or var27.animateRelease then
                animateTo(var28)
                return
            end

            moveTo(var28, false)
        end, {
            var1,
            onDragContinue,
            arg1.onActivated,
            var2
        }),
        onDragStart = onDragStart,
        position = position,
        refit = var22,
        windowRef = windowRef
    }
end

return useWindowController
