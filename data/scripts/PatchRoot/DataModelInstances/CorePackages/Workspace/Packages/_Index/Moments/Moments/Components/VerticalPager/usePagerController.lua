-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Foundation = require(MomentsParent.Foundation)
local React = require(MomentsParent.React)
local Signals = require(MomentsParent.Signals)
local SignalsReact = require(MomentsParent.SignalsReact)

local Constants = require(script.Parent.Constants)
local _Types = require(script.Parent.Types)
local snapMath = require(script.Parent.snapMath)
local pagerNavigation = require(script.Parent.pagerNavigation)
local createDragTravelTracker = require(script.Parent.createDragTravelTracker)
local pagerPressBlockers = require(script.Parent.pagerPressBlockers)
local FFlagMomentsEngagementToastSwipe = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local usePreferences = Foundation.Hooks.usePreferences

local function usePagerController(tbl1)
    local scrollingFrame = tbl1.scrollingFrame
    local store = tbl1.store
    local itemHeight = tbl1.itemHeight
    local gap = tbl1.gap
    local active = tbl1.active
    local nativeScrollEnabled = tbl1.nativeScrollEnabled

    local var1 = React.useRef(store)
    var1.current = store
    local var2 = React.useRef(itemHeight)
    var2.current = itemHeight

    local var3 = React.useRef(itemHeight + gap)
    var3.current = itemHeight + gap
    local var4 = React.useRef(tbl1.snapSensitivity)
    var4.current = tbl1.snapSensitivity
    local var5 = React.useRef(tbl1.animationSpeed)
    var5.current = tbl1.animationSpeed
    local var6 = React.useRef(tbl1.analytics)
    var6.current = tbl1.analytics

    local var7 = React.useRef(active)
    var7.current = active

    local reducedMotion = usePreferences().reducedMotion
    local var8 = React.useRef(reducedMotion)
    var8.current = reducedMotion

    local var9 = React.useRef(nil)
    local var10 = React.useRef(false)
    local var11 = React.useRef(0)

    local var12 = React.useRef(0)
    local var13 = React.useRef(false)

    local var14 = React.useRef({})

    local var15 = React.useRef(0)

    local var16 = React.useRef(0)

    local var17 = React.useRef(store.getCurrentIndex(false))
    local var18 = React.useRef(0)

    local var19 = React.useRef(0)
    local var20 = React.useRef(false)

    local var21 = React.useRef(true)

    local var22 = React.useRef(nil)

    local var23 = React.useMemo(function()
        local get, set = Signals.createSignal(var1.current.getCurrentIndex(false))
        return { get = get, set = set }
    end, {})
    local var24 = React.useMemo(function()
        local get, set = Signals.createSignal("Idle")
        return { get = get, set = set }
    end, {})

    local var25 = if FFlagMomentsHideNavBarOnScroll then React.useMemo(createDragTravelTracker, {}) else nil

    local var26 = React.useCallback(function(arg1)
        if var24.get(false) == arg1 then
            return
        end
        var24.set(arg1)
        local current = var6.current
        if current and current.onScrollStateChanged then
            current.onScrollStateChanged(arg1)
        end
    end, { var24 })

    local var27 = React.useCallback(function(num1: number)
        if var23.get(false) == num1 then
            return
        end
        var23.set(num1)
        local current = var6.current
        if current and current.onActiveItemChanged then
            current.onActiveItemChanged(num1, var1.current.getItems(false)[num1])
        end
    end, { var23 })

    local var28 = React.useCallback(function()
        local current = var22.current
        if current ~= nil then
            var22.current = nil
            var1.current.removeItem(current)
        end
    end, {})

    local var29 = React.useCallback(function()
        if var9.current then
            var9.current:Disconnect()
            var9.current = nil
        end
        var10.current = false

        var28()
    end, { var28 })

    local var30 = React.useCallback(function(y: number)
        if not scrollingFrame then
            return
        end

        var29()
        var10.current = true
        var26("Settling")

        var12.current = scrollingFrame.CanvasPosition.Y
        scrollingFrame:ResetScrollVelocity()

        var9.current = RunService.Heartbeat:Connect(function(deltaTime: number)
            local var30 = scrollingFrame

            if not var30 or not var10.current or var13.current or not var21.current then
                var29()
                return
            end

            var30:ResetScrollVelocity()

            local num1 = math.min(deltaTime, Constants.MAX_SPRING_DELTA)
            local y2, current = snapMath.advanceCriticalDampedSpring(var12.current, var11.current, y, num1, var5.current)

            var11.current = current
            var12.current = y2
            var30.CanvasPosition = Vector2.new(0, y2)

            local var32 = y - y2

            if math.abs(var32) < Constants.POSITION_THRESHOLD and math.abs(var11.current) < Constants.VELOCITY_THRESHOLD then
                var30.CanvasPosition = Vector2.new(0, y)
                var12.current = y

                var29()
                var26("Idle")
            end
        end)
    end, { scrollingFrame, var29, var26 })

    local var31 = React.useCallback(function(num1: number, current: number, bool1: boolean?)
        if not scrollingFrame then
            return
        end
        local current2 = var1.current
        local var31 = snapMath.clampIndex(num1, current2.getCount(false))
        local currentIndex = current2.getCurrentIndex(false)
        local current3 = var6.current
        local onTargetCommitted = if var31 == currentIndex or current3 == nil then nil else current3.onTargetCommitted
        local onUserStep = if bool1 and var31 ~= currentIndex and current3 ~= nil then current3.onUserStep else nil

        local function commitTarget() -- Luacid: Inlined by compiler; 3 call sites recovered
            if onTargetCommitted ~= nil then
                onTargetCommitted(currentIndex, var31, current2.getItems(false)[var31])
            end
            if onUserStep ~= nil then
                onUserStep(currentIndex, var31)
            end
            current2.goToItem(var31)
        end

        var17.current = var31

        if var2.current <= 0 then
            commitTarget()
            return
        end

        local y = snapMath.offsetForIndex(var31, var3.current)
        if var8.current then
            commitTarget()
            var29()
            scrollingFrame.CanvasPosition = Vector2.new(0, y)

            var27(var31)
            var26("Idle")
            return
        end

        if onTargetCommitted ~= nil then
            var26("Settling")
        end

        commitTarget()
        var11.current = current
        var30(y)
    end, {
        scrollingFrame,
        var30,
        var29,
        var26,
        var27
    })

    local var32 = React.useCallback(function(velocity: number)
        if not scrollingFrame then
            return
        end
        local count = var1.current.getCount(false)
        local current = var2.current
        if count <= 0 or current <= 0 then
            return
        end

        local canvasPositionY = scrollingFrame.CanvasPosition.Y
        local current2 = var3.current

        local toIndex = snapMath.resolveSnapIndex(canvasPositionY, velocity, current2, count, var4.current)

        local current3 = var6.current
        if current3 and current3.onSnap then
            local fromIndex = snapMath.nearestIndexForOffset(canvasPositionY, current2, count)
            current3.onSnap({ fromIndex = fromIndex, toIndex = toIndex, velocity = velocity })
        end

        var31(toIndex, -velocity, true)
    end, { scrollingFrame, var31 })

    local scrollToIndex = React.useCallback(function(num1: number)
        var31(num1, 0)
    end, { var31 })

    local var33 = React.useCallback(function()
        var31(var1.current.getCurrentIndex(false) + 1, 0, true)
    end, { var31 })

    local previous = React.useCallback(function()
        var31(var1.current.getCurrentIndex(false) - 1, 0, true)
    end, { var31 })

    local removeItem = React.useCallback(function(current: number)
        local current2 = var1.current

        if var22.current ~= nil then
            return
        end
        local currentIndex = current2.getCurrentIndex(false)
        local count = current2.getCount(false)

        if current ~= currentIndex or count <= 1 then
            current2.removeItem(current)
            return
        end

        local var34 = snapMath.neighborForRemoval(currentIndex, count)
        local current3 = var2.current

        if not scrollingFrame or current3 <= 0 or var8.current then
            current2.removeItem(current)
            return
        end

        var17.current = var34
        var11.current = 0

        var30(snapMath.offsetForIndex(var34, var3.current))
        var22.current = current
    end, { scrollingFrame, var30 })

    React.useEffect(function()
        local var37 = scrollingFrame
        if not var37 then
            return
        end

        local connection = var37:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            if var2.current <= 0 then
                return
            end

            local count = var1.current.getCount(false)
            var27(snapMath.nearestIndexForOffset(var37.CanvasPosition.Y, var3.current, count))

            if var13.current or var10.current or not active then
                return
            end

            var19.current = os.clock()
            if var20.current then
                return
            end
            var20.current = true

            local function runSettle()
                if not var21.current or var13.current or var10.current or not var7.current then
                    var20.current = false
                    return
                end

                if os.clock() - var19.current < Constants.SETTLE_DEBOUNCE_SECONDS then
                    task.delay(Constants.SETTLE_DEBOUNCE_SECONDS, runSettle)
                    return
                end

                var20.current = false

                if var2.current <= 0 then
                    return
                end
                local current = var3.current
                local canvasPositionY = var37.CanvasPosition.Y
                local currentIndex = var1.current.getCurrentIndex(false)
                local var38 = snapMath.resolveSettleIndex(
                    currentIndex,
                    canvasPositionY,
                    current,
                    var1.current.getCount(false),
                    Constants.WHEEL_PAGE_TURN_FRACTION,
                    1
                )
                if var38 ~= currentIndex
                    or math.abs(canvasPositionY - snapMath.offsetForIndex(currentIndex, current)) > Constants.POSITION_THRESHOLD
                then
                    var31(var38, 0, true)
                end
            end

            task.delay(Constants.SETTLE_DEBOUNCE_SECONDS, runSettle)
        end)

        return function()
            connection:Disconnect()
            var20.current = false
        end
    end, {
        scrollingFrame,
        active,
        var27,
        var31
    })

    React.useEffect(function()
        local var37 = scrollingFrame
        if not var37 or not active then
            return
        end

        local function isDragInput(input): boolean -- Luacid: Inlined by compiler; 1 call site recovered
            return input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
        end

        local var38 = pagerNavigation.shouldTrackDrag(true, nativeScrollEnabled)

        var14.current = {}

        local function isWithinFrame(input): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
            local inputPosition = input.Position
            local absolutePosition = var37.AbsolutePosition
            local absoluteSize = var37.AbsoluteSize

            return inputPosition.X >= absolutePosition.X
                and inputPosition.X <= absolutePosition.X + absoluteSize.X
                and inputPosition.Y >= absolutePosition.Y
                and inputPosition.Y <= absolutePosition.Y + absoluteSize.Y
        end

        local connection = UserInputService.InputBegan:Connect(function(input: InputObject)
            if FFlagMomentsEngagementToastSwipe and pagerPressBlockers.isBlocked(input.Position)
                or not var38
                or not isDragInput(input)
                or var14.current[input]
                or not isWithinFrame(input)
            then
                return
            end

            local bool1 = next(var14.current) == nil
            var14.current[input] = true
            if not bool1 then
                return
            end

            var13.current = true
            var15.current = var37.CanvasPosition.Y
            var29()
            var26("Dragging")
            if var25 ~= nil then
                var25.began(input)
            end
        end)

        local connection2 = if var25 ~= nil then UserInputService.TouchMoved:Connect(var25.moved) else nil

        local connection3 = UserInputService.InputEnded:Connect(function(input: InputObject)
            if not var14.current[input] then
                return
            end
            var14.current[input] = nil
            if var25 ~= nil then
                var25.ended(input)
            end

            if next(var14.current) ~= nil then
                return
            end
            var13.current = false

            local scrollVelocityY = var37:GetScrollVelocity().Y
            if not (math.abs(var37.CanvasPosition.Y - var15.current) > Constants.POSITION_THRESHOLD)
                and math.abs(scrollVelocityY) < Constants.VELOCITY_THRESHOLD
            then
                var26("Idle")
                return
            end
            var32(scrollVelocityY)
        end)

        local connection4 = nil

        local function onWheel(num1: number) -- Luacid: Inlined by compiler; 2 call sites recovered
            local var39, current = pagerNavigation.resolveWheelGesture(os.clock(), var16.current, Constants.WHEEL_COOLDOWN_SECONDS)

            var16.current = current

            if var39 then
                var31(var1.current.getCurrentIndex(false) + num1, 0, true)
            end
        end

        if not nativeScrollEnabled then
            connection4 = UserInputService.InputChanged:Connect(function(input: InputObject)
                if input.UserInputType ~= Enum.UserInputType.MouseWheel or not isWithinFrame(input) then
                    return
                end

                local inputPositionZ = input.Position.Z
                if inputPositionZ > 0 then
                    onWheel(-1)
                elseif inputPositionZ < 0 then
                    onWheel(1)
                end
            end)
        end

        return function()
            connection:Disconnect()
            connection3:Disconnect()
            if connection2 then
                connection2:Disconnect()
            end
            if var25 ~= nil then
                var25.reset()
            end
            if connection4 then
                connection4:Disconnect()
            end
        end
    end, {
        scrollingFrame,
        active,
        nativeScrollEnabled,
        var29,
        var26,
        var32,
        var31,
        var33,
        previous,
        var25
    })

    local var37 = SignalsReact.useSignalState(store.getCount)
    local var38 = SignalsReact.useSignalState(store.getCurrentIndex)

    React.useEffect(function()
        local var39 = scrollingFrame
        local current = itemHeight + gap
        if not var39 or itemHeight <= 0 then
            var18.current = current
            return
        end

        local var34 = snapMath.clampIndex(var38, var37)

        if current ~= var18.current or var34 ~= var17.current then
            var29()
            var39.CanvasPosition = Vector2.new(0, snapMath.offsetForIndex(var34, current))
            var17.current = var34

            var27(var34)

            var26("Idle")
        end

        var18.current = current
    end, {
        scrollingFrame,
        var37,
        var38,
        itemHeight,
        gap,
        var29,
        var27,
        var26
    })

    React.useEffect(function()
        if not active then
            var29()
            var26("Idle")
        end
    end, { active, var29, var26 })

    React.useEffect(function()
        var21.current = true
        return function()
            var21.current = false
            var29()
        end
    end, { var29 })

    return React.useMemo(function()
        return {
            getActiveIndex = var23.get,
            getScrollState = var24.get,
            getDragTravel = if var25 == nil then nil else var25.getTravel,
            scrollToIndex = scrollToIndex,
            next = var33,
            previous = previous,
            removeItem = removeItem
        }
    end, {
        var23,
        var24,
        var25,
        scrollToIndex,
        var33,
        previous,
        removeItem
    })
end

return usePagerController
