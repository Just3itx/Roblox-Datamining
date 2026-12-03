-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Foundation = require(MomentsParent.Foundation)
local React = require(MomentsParent.React)

local Constants = require(script.Parent.Constants)
local _SwipeableToastView = require(script.Parent.SwipeableToastView)
local createSwipeMachine = require(script.Parent.createSwipeMachine)
local swipeMath = require(script.Parent.swipeMath)
local pagerPressBlockers = require(Moments.Components.VerticalPager.pagerPressBlockers)
local snapMath = require(Moments.Components.VerticalPager.snapMath)
local useTouchScrollEnabled = require(Moments.Hooks.useTouchScrollEnabled)

local usePreferences = Foundation.Hooks.usePreferences

local function isWithin(arg1, position: vector): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    local absolutePosition = arg1.AbsolutePosition
    local absoluteSize = arg1.AbsoluteSize

    return position.X >= absolutePosition.X
        and position.X <= absolutePosition.X + absoluteSize.X
        and position.Y >= absolutePosition.Y
        and position.Y <= absolutePosition.Y + absoluteSize.Y
end

local function useSwipeableToastViewModel(current)
    local reducedMotion = usePreferences().reducedMotion
    local var1 = useTouchScrollEnabled()

    local var2, scrollerRef = React.useState(nil)
    local var4, var5 = React.useState(0)

    local layout = swipeMath.createLayout(current.hostSize.X, current.width, current.restTop, var4)
    local var6 = React.useRef(layout)
    var6.current = layout

    local var7 = React.useRef(current)
    var7.current = current

    local var8 = React.useState(function()
        return createSwipeMachine(reducedMotion)
    end)
    var8.setReducedMotion(reducedMotion)

    local canvasY, var10 = React.useBinding(0)
    local expanded, var12 = React.useBinding(false)
    local cardVisible, var14 = React.useBinding(false)
    local var15, var16 = React.useBinding(false)

    local var17 = React.useRef(nil)
    local var18 = React.useRef(0)

    local var19 = React.useMemo(function()
        local bool1 = false
        local connection = nil
        local var19 = nil
        local var20 = nil
        local var21 = nil

        local function canvasFor(target) -- Luacid: Inlined by compiler; 4 call sites recovered
            local current2 = var6.current
            return if target == "exit" then current2.exit else current2.rest
        end

        local function offsetFor(target) -- Luacid: Inlined by compiler; 1 call site recovered
            return swipeMath.offsetForCanvas(canvasFor(target), var6.current)
        end

        local function stopSpring() -- Luacid: Inlined by compiler; 5 call sites recovered
            if connection then
                connection:Disconnect()
                connection = nil
            end
        end

        local function stopTimer() -- Luacid: Inlined by compiler; 3 call sites recovered
            if var19 then
                task.cancel(var19)
                var19 = nil
            end
        end

        local function startSpring(arg1, target, num1: number)
            stopSpring()
            local canvasPositionY = arg1.CanvasPosition.Y
            local var22 = swipeMath.offsetForCanvas(canvasPositionY, var6.current)
            local var23 = num1 * swipeMath.offsetSlope(canvasPositionY, var6.current)
            arg1:ResetScrollVelocity()
            connection = RunService.Heartbeat:Connect(function(deltaTime: number)
                arg1:ResetScrollVelocity()
                local var24 = offsetFor(target)
                var22, var23 = snapMath.advanceCriticalDampedSpring(
                    var22,
                    var23,
                    var24,
                    math.min(deltaTime, Constants.MAX_SPRING_DELTA),
                    Constants.ANIMATION_SPEED
                )
                local bool2 = math.abs(var24 - var22) < Constants.POSITION_THRESHOLD and math.abs(var23) < Constants.VELOCITY_THRESHOLD

                if bool2 then
                    var22 = var24
                end

                local y = if bool2 then canvasFor(target) else swipeMath.canvasForOffset(var22, var6.current)
                arg1.CanvasPosition = Vector2.new(0, y)
                var10(arg1.CanvasPosition.Y)
                if bool2 or target == "exit" and swipeMath.isOffscreen(y, var6.current) then
                    stopSpring()
                    var21(var8.settled())
                end
            end)
        end

        local function syncInteractive()
            local phase = var8.getPhase()
            local bool2 = phase == "resting" or phase == "dragging" or phase == "settling"
            if bool2 and var20 == nil and var2 then
                var20 = pagerPressBlockers.register(var2)
            elseif not bool2 and var20 ~= nil then
                var20()
                var20 = nil
            end
            var16(bool2)
        end

        var21 = function(tbl1)
            if bool1 then
                return
            end
            for _, value in tbl1 do
                local kind = value.kind
                if kind == "expand" then
                    var12(true)
                elseif kind == "collapse" then
                    var12(false)
                elseif kind == "jump" then
                    stopSpring()
                    var14(true)
                    if var2 then
                        var2:ResetScrollVelocity()
                        var2.CanvasPosition = Vector2.new(0, (canvasFor(value.target or "rest")))
                        var10(var2.CanvasPosition.Y)
                    end
                elseif kind == "spring" then
                    var14(true)
                    if var2 then
                        local var22 = if value.carryVelocity then var18.current else 0
                        startSpring(var2, value.target or "rest", var22)
                    end
                elseif kind == "stopSpring" then
                    stopSpring()
                elseif kind == "dismiss" then
                    var7.current.onDismiss()
                elseif kind == "exited" then
                    var14(false)
                    var7.current.onExited()
                elseif kind == "pauseTimer" then
                    stopTimer()
                elseif kind == "restartTimer" then
                    stopTimer()

                    var19 = task.delay(var7.current.duration, function()
                        var19 = nil
                        if not bool1 then
                            var7.current.onDismiss()
                        end
                    end)
                end
            end
            if not bool1 then
                syncInteractive()
            end
        end

        return {
            runActions = var21,
            syncInteractive = syncInteractive,
            dispose = function()
                bool1 = true
                stopSpring()
                stopTimer()

                if var20 ~= nil then
                    var20()
                    var20 = nil
                end
            end
        }
    end, { var2, var8 })

    React.useEffect(function()
        var19.syncInteractive()
        return var19.dispose
    end, { var19 })

    local bool1 = var4 > 0
    React.useEffect(function()
        if var2 and bool1 then
            var19.runActions(var8.start())
        end
    end, {
        var19,
        var8,
        bool1,
        var2
    })
    React.useEffect(function()
        if current.isExiting then
            var19.runActions(var8.requestExit())
        end
    end, { var19, var8, current.isExiting })

    React.useEffect(function()
        local var20 = var2

        if not var20 then
            return nil
        end

        local connection = UserInputService.InputBegan:Connect(function(input: InputObject)
            if input.UserInputType ~= Enum.UserInputType.Touch
                or var17.current ~= nil
                or not var15:getValue()
                or not isWithin(var20, input.Position)
            then
                return
            end
            var17.current = {
                input = input,
                canvasY = var20.CanvasPosition.Y
            }
            var19.runActions(var8.press())
        end)

        local connection2 = UserInputService.InputEnded:Connect(function(input: InputObject)
            local current2 = var17.current
            if current2 == nil or current2.input ~= input then
                return
            end
            var17.current = nil
            local scrollVelocityY = var20:GetScrollVelocity().Y
            var18.current = scrollVelocityY
            local current3 = var6.current
            local canvasPositionY = var20.CanvasPosition.Y
            local var21 = swipeMath.offsetForCanvas(canvasPositionY, current3)

            local var22 = scrollVelocityY * swipeMath.offsetSlope(canvasPositionY, current3)
            var19.runActions(var8.release(swipeMath.resolveRelease(var21, var22, current3.cardHeight)))
        end)

        return function()
            connection:Disconnect()
            connection2:Disconnect()
            if var17.current ~= nil then
                var17.current = nil
                var18.current = 0
                var19.runActions(var8.release("rest"))
            end
        end
    end, { var19, var8, var2 })

    local onCanvasPositionChanged = React.useCallback(function(arg1)
        local canvasPositionY = arg1.CanvasPosition.Y
        var10(canvasPositionY)
        local current2 = var17.current
        if current2 ~= nil and math.abs(canvasPositionY - current2.canvasY) > Constants.POSITION_THRESHOLD then
            var19.runActions(var8.scroll())
        end
    end, { var19, var8 })

    local onCardSizeChanged = React.useCallback(function(arg1)
        var5(arg1.AbsoluteSize.Y)
    end, {})

    return {
        scrollerRef = scrollerRef,
        scrollerPosition = expanded:map(function(bool2: boolean): UDim2
            if bool2 then
                return UDim2.new()
            end

            return UDim2.fromOffset(layout.restLeft, layout.restTop)
        end),
        scrollerSize = expanded:map(function(bool2: boolean): UDim2
            if bool2 then
                return UDim2.fromScale(1, 1)
            end

            return UDim2.fromOffset(layout.width, layout.cardHeight)
        end),
        canvasSize = UDim2.new(0, 0, 1, layout.exit),
        scrollingEnabled = var15:map(function(bool2: boolean)
            return bool2 and var1
        end),
        onCanvasPositionChanged = onCanvasPositionChanged,
        cardPosition = React.joinBindings({ canvasY = canvasY, expanded = expanded }):map(function(tbl1): UDim2
            local xOffset, yOffset = swipeMath.cardCanvasPosition(tbl1.canvasY, tbl1.expanded, layout)
            return UDim2.fromOffset(xOffset, yOffset)
        end),
        cardVisible = cardVisible,
        cardWidth = current.width,
        onCardSizeChanged = onCardSizeChanged,
        card = current.card,
        ZIndex = current.ZIndex
    }
end

return useSwipeableToastViewModel
