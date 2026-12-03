-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:32:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent
local Dash = require(FoundationParent.Dash)
local Otter = require(FoundationParent.Otter)
local React = require(FoundationParent.React)
local ReactOtter = require(FoundationParent.ReactOtter)
local ReactRoblox = require(FoundationParent.ReactRoblox)
local ReactUtils = require(FoundationParent.ReactUtils)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayer = require(Foundation.Enums.ElevationLayer)

local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)

local SheetContext = require(script.Parent.SheetContext)
local Types = require(script.Parent.Types)

local SheetType = require(script.Parent.SheetType)

local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local useScreenHeight = require(script.Parent.useScreenHeight)

local Backdrop = require(Foundation.Components.Backdrop)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)

local usePreferences = require(Foundation.Providers.Preferences.usePreferences)

local tbl1 = { defaultSnapPointIndex = 1, testId = "--foundation-sheet" }

local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function advanceCriticalDampedSpring(num1: number, current: number, num2: number, deltaTime: number): (number, number) -- Luacid: Inlined by compiler; 1 call site recovered
    local num3 = num1 - num2
    local num4 = math.rad(1440) * deltaTime
    local num5 = math.exp(-num4)
    local num6 = current + math.rad(1440) * num3

    local num7 = (num3 + num6 * deltaTime) * num5
    local num8 = (current - num6 * num4) * num5

    return num2 + num7, num8
end

return React.memo(React.forwardRef(function(arg1, arg2) -- name: BottomSheet
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useOverlay()
    local var3 = useTokens()
    local owner = useElevation(ElevationLayer.Sheet, { stackAboveOwner = false })

    local reducedMotion = usePreferences().reducedMotion

    local var5 = useScreenHeight()

    local var6, var7 = React.useState(if var2 then var2.AbsoluteSize.Y else 0)
    local var8, var9 = React.useState(0)
    local var10 = React.useMemo(function()
        return { var8 }
    end, { var8 })
    local var11 = var1.snapPoints or var10

    local var12 = React.useCallback(function(num1: number)
        return if num1 > 1 then num1 else num1 * var5
    end, { var5 })

    local num1 = 0
    local huge = math.huge
    for _, value in var11 do
        local var13 = var12(value)
        if num1 < var13 then
            num1 = var13
        end

        huge = math.min(huge, var13)
    end
    local num2 = math.min(num1, var5)
    if var6 > 0 then
        num2 = math.min(num2, var6)
    end
    local num3 = math.min(huge, num2)

    local bottom = useHardwareInsets(var2).bottom

    local var13 = React.useRef(0)
    local var14 = React.useRef(false)

    local var15 = React.useRef(var1.onSnapPointChanged)
    var15.current = var1.onSnapPointChanged

    local transparency, var17 = useAnimatedBinding(1, function()
        if var14.current then
            var1.onClose()
        end
    end)
    local sheetHeightAvailable, setSheetHeightAvailable = React.useBinding(-bottom)
    local actionsHeight, setActionsHeight = React.useBinding(0)
    local hasActionsDivider, setHasActionsDivider = React.useBinding(false)
    local hasHeader, setHasHeader = React.useBinding(false)
    local hasFullBleed = childrenHasFullBleed(var1.children)
    local fullBleedHeight, setFullBleedHeight = React.useBinding(0)

    local var29 = React.useRef(0)
    local ref = React.useRef(nil)
    local innerScrollY, var32 = React.useBinding(0)
    local innerScrollingRef = React.useRef(nil)
    local innerScrollingEnabled, var35 = React.useBinding(false)

    local var36 = React.useRef(false)
    local setIsContentReversed = React.useCallback(function(current: boolean)
        var36.current = current
    end, {})

    local contentRevealOffset = React.useMemo(function()
        if var1.snapPoints == nil then
            return nil
        end
        return sheetHeightAvailable:map(function(num4: number): number
            local var38 = num4 + var3.Margin.Small
            return num2 - math.clamp(var38, num3, num2)
        end)
    end, {
        var1.snapPoints == nil,
        sheetHeightAvailable,
        num3,
        num2,
        var3.Margin.Small
    })

    local var39 = React.useRef(false)
    local var40 = React.useRef(0)
    local var41 = React.useRef(nil)
    local var42 = React.useRef(false)
    local var43 = React.useRef(0)

    local var44 = React.useRef(false)
    local var45, var46 = React.useState(false)
    local isVerticalSheetGesture = var45
    local var48 = var46
    local var49 = React.useCallback(function(current: boolean)
        if var44.current == current then
            return
        end
        var44.current = current
        var48(current)
    end, {})

    local var50 = React.useCallback(function()
        if var41.current then
            var41.current:Disconnect()
            var41.current = nil
        end
        var40.current = 0
        var42.current = false
    end, {})

    local var51 = React.useCallback(function(y: number)
        var50()
        var42.current = true

        if ref.current then
            ref.current:ResetScrollVelocity()
        end

        var41.current = game:GetService("RunService").Heartbeat:Connect(function(deltaTime: number)
            if not (ref.current and var42.current) then
                var50()
                return
            end

            local y2, current = advanceCriticalDampedSpring(ref.current.CanvasPosition.Y, var43.current, y, deltaTime)

            var43.current = current
            ref.current.CanvasPosition = Vector2.new(0, y2)
            local var51 = y - ref.current.CanvasPosition.Y

            if math.abs(var51) < 0.5 and math.abs(var43.current) < 1 then
                ref.current.CanvasPosition = Vector2.new(0, y)
                var50()
            end
        end)
    end, { var50 })

    local var52 = React.useCallback(function(num4: number): number
        return math.min(var12(num4), num2) + bottom
    end, { bottom, var12, num2 })

    local var53 = React.useCallback(function(current: number)
        var13.current = current
        var51(var52(var11[current]))
        if var15.current then
            var15.current(var11[current], current)
        end
    end, { var52, var11 })

    local var54 = React.useCallback(function(current: number)
        var50()
        var13.current = current
        if ref.current then
            ref.current.CanvasPosition = Vector2.new(0, var52(var11[current]))
        end
        if var15.current then
            var15.current(var11[current], current)
        end
    end, { var50, var52, var11 })

    local var55 = React.useCallback(function(bool1: boolean?)
        if var14.current then
            return
        end

        if reducedMotion and not bool1 then
            var14.current = true
            var50()
            if ref.current then
                ref.current.CanvasPosition = Vector2.new(0, 0)
            end
            var17((Otter.instant(1)))
        else
            var43.current = -var40.current
            var51(0)
            var17(Otter.ease(1, { duration = var3.Time.Time_100 }))

            var14.current = true
        end
    end, { var51, var50, reducedMotion })

    local var56 = React.useCallback(function(): boolean
        local num4 = math.floor(num2 + bottom)
        return var29.current >= num4 - 0.01
    end, { num2, bottom })

    local var57 = React.useCallback(function()
        local bool1 = innerScrollY:getValue() <= 0
        local var57 = var56()

        if not var36.current then
            if not var57 and var40.current < 0 or var40.current > 0 and bool1 and var39.current then
                var35(false)
            elseif (var40.current < 0 or var40.current == 0) and var57 then
                var35(true)
            end

            return
        end

        if var39.current and not (innerScrollingEnabled:getValue() or var57) then
            return
        end
        local current = innerScrollingRef.current
        local bool2 = current == nil or innerScrollY:getValue() >= current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y - 1
        local current2 = var40.current
        local current3 = var39.current

        if current3 then
            if not (current2 > 0 and bool1) then
                if current2 < 0 then
                    bool1 = bool2 and not var57
                else
                    bool1 = false
                end
            end
        else
            bool1 = current3
        end
        var35(not bool1)
    end, { var56 })

    local var58 = React.useCallback(function()
        local current = var40.current
        local var58 = var29.current - current / 2.35

        local tbl2 = {{ index = 0, position = 0 }}

        for index, value2 in var11 do
            table.insert(tbl2, { index = index, position = var52(value2) })
        end

        table.sort(tbl2, function(arg3, arg4): boolean
            return math.abs(arg3.position - var58) < math.abs(arg4.position - var58)
        end)
        local var59 = tbl2[1]

        if var39.current then
            return
        end

        var43.current = -current
        if var59.index == 0 then
            var55(true)
            return
        end
        var53(var59.index)
    end, {
        var11,
        var53,
        var52,
        var55
    })

    local var59 = if Flags.FoundationBottomSheetKeepsSnapPoint then React.useCallback(function()
        local var59 = var11[var13.current]
        if var59 == nil or var12(var59) >= num2 then
            return
        end

        local num4 = 1
        for value, value2 in var11 do
            if var12(value2) > var12(var11[num4]) then
                num4 = value
            end
        end

        var13.current = num4
        if var15.current then
            var15.current(var11[num4], num4)
        end
    end, { var11, var12, num2 }) else nil

    React.useEffect(function()
        if var2 then
            local var60 = if Flags.FoundationBottomSheetKeepsSnapPoint and var11[var13.current] ~= nil then var13.current else var1.defaultSnapPointIndex

            if reducedMotion then
                var54(var60)
                var17(Otter.instant(0))
            else
                var53(var60)
                var17(Otter.ease(0, { duration = var3.Time.Time_100 }))
            end

            local var61 = var12(var11[var60])
            local bool1 = num2 <= var61
            var35(bool1 or var36.current)
        end
        return function()
            var50()
        end
    end, {
        var2,
        var11,
        var1.defaultSnapPointIndex,
        var53,
        var12,
        var54,
        reducedMotion
    })

    React.useLayoutEffect(function()
        if not var2 then
            return
        end

        var7(var2.AbsoluteSize.Y)
        local connection = var2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            var7(var2.AbsoluteSize.Y)
        end)
        return function()
            connection:Disconnect()
        end
    end, { var2 })

    React.useEffect(function()
        local connection = game:GetService("UserInputService").TouchPan:Connect(function(_: {Vector2}, totalTranslation: Vector2, velocity: Vector2, _userInputState: Enum.UserInputState)
            var40.current = velocity.Y
            if var39.current and totalTranslation and math.abs(totalTranslation.Y) > math.abs(totalTranslation.X) then
                var49(true)
            end

            var57()
        end)
        local connection2 = game:GetService("UserInputService").InputBegan:Connect(function()
            var39.current = true
            var40.current = 0
            var49(false)
            var50()
        end)
        local connection3 = game:GetService("UserInputService").InputEnded:Connect(function()
            if var39.current == false then
                return
            end

            var39.current = false
            var49(false)
            var40.current = if ref.current then ref.current:GetScrollVelocity().Y else 0

            if var36.current then
                var35(true)
            end

            if not (var56() or var14.current) then
                var58()
                return
            end

            var35(true)
            if Flags.FoundationBottomSheetKeepsSnapPoint and not var14.current then
                var59()
            end
        end)

        return function()
            var49(false)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, {
        var2,
        var58,
        var57,
        var50,
        var56,
        var49,
        var59
    })

    local closeAffordanceRef = React.useRef(nil)
    local contentStartRef, setContentStartRef = React.useState(nil)

    local innerSurface, var64 = React.useState(nil)
    local var4 = ReactUtils.useComposedRef(arg2, var64)

    React.useImperativeHandle(var1.sheetRef, function()
        return { close = var55 }
    end, {})

    local var16 = React.useMemo(function()
        return {
            actionsHeight = actionsHeight,
            setActionsHeight = setActionsHeight,
            hasActionsDivider = hasActionsDivider,
            setHasActionsDivider = setHasActionsDivider,
            sheetHeightAvailable = sheetHeightAvailable,
            setSheetHeightAvailable = setSheetHeightAvailable,
            safeAreaPadding = bottom,
            bottomPadding = 200,
            innerScrollingEnabled = innerScrollingEnabled,
            innerScrollY = innerScrollY,
            innerScrollingRef = innerScrollingRef,
            setInnerScrollY = function(num4: number)
                var32(num4)
                var57()
            end,
            hasHeader = hasHeader,
            setHasHeader = setHasHeader,
            hasFullBleed = hasFullBleed,
            fullBleedHeight = fullBleedHeight,
            setFullBleedHeight = setFullBleedHeight,
            closeSheet = var55,
            hasRadius = true,
            sheetType = SheetType.Bottom,
            innerSurface = innerSurface,
            testId = var1.testId,
            closeAffordanceRef = closeAffordanceRef,
            contentStartRef = contentStartRef,
            setContentStartRef = setContentStartRef,
            isVerticalSheetGesture = isVerticalSheetGesture,
            contentRevealOffset = contentRevealOffset,
            setIsContentReversed = setIsContentReversed
        }
    end, {
        var1.testId,
        var55,
        bottom,
        var57,
        innerSurface,
        closeAffordanceRef,
        contentStartRef,
        hasFullBleed,
        isVerticalSheetGesture,
        contentRevealOffset,
        setIsContentReversed
    })

    local createElement = React.createElement
    local var67 = View
    local tbl2 = {
        ZIndex = 5,
        backgroundStyle = var3.Color.Content.Muted,
        Position = UDim2.new(0.5, 0, 0, if hasFullBleed then var3.Padding.Small else -var3.Padding.XSmall),
        AnchorPoint = Vector2.new(0.5, 0),
        tag = "align-y-center size-1000-100 padding-y-small radius-small",
        testId = `{var1.testId}--gripper`
    }

    local gripper = createElement(var67, tbl2, {
        TouchTarget = React.createElement(View, {
            tag = "size-1000-600",
            stateLayer = {
                affordance = StateLayerAffordance.None
            },
            onActivated = function()
                var39.current = false
                if var36.current and innerScrollingRef.current then
                    local current = innerScrollingRef.current

                    local y = math.max(0, current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y)
                    var32(y)
                    current.CanvasPosition = Vector2.new(0, y)
                    current:ResetScrollVelocity()
                elseif innerScrollingRef.current then
                    var32(0)
                    innerScrollingRef.current.CanvasPosition = Vector2.new(0, 0)
                    innerScrollingRef.current:ResetScrollVelocity()
                end
                if not (#var11 > 1) then
                    var55()

                    return
                end

                local var68 = var13.current % #var11 + 1
                if reducedMotion then
                    var54(var68)
                else
                    var53(var68)
                end
                local var69 = var12(var11[var68])
                local bool1 = num2 <= var69
                var35(bool1 or var36.current)
            end
        })
    })

    local var68

    if var2 then
        local createPortal = ReactRoblox.createPortal
        local createElement2 = React.createElement
        local var69 = View
        local tbl3 = {
            ZIndex = owner.zIndex,
            ref = var4,
            selection = Types.nonSelectable,
            selectionGroup = Types.isolatedSelectionGroup,
            tag = "size-full",
            testId = `{var1.testId}--surface`
        }
        local createElement3 = React.createElement
        local str1 = "ScrollingFrame"
        local tbl4 = {
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(1, 0, 1, num2 + bottom),
            ClipsDescendants = false,
            BackgroundTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 0,
            ref = ref
        }

        tbl4[React.Change.CanvasPosition] = function(arg3)
            var29.current = arg3.CanvasPosition.Y
            local value = if contentRevealOffset then contentRevealOffset:getValue() else nil
            setSheetHeightAvailable(var29.current - bottom - var3.Margin.Small)

            if contentRevealOffset and value then
                local current = innerScrollingRef.current
                local var70 = contentRevealOffset:getValue() - value
                if var36.current and current and var70 ~= 0 then
                    current.CanvasPosition = Vector2.new(0, current.CanvasPosition.Y + var70)
                end
            end
            var57()
            if var29.current <= 0 then
                var55()
            end
        end
        local tbl5 = { SheetContainer = 0, Shadow = 0, Backdrop = 0 }
        local createElement4 = React.createElement
        local var70 = View
        local tbl6 = {
            Size = UDim2.new(1, 0, 1, 200 - num2 - bottom),
            Position = UDim2.new(0, 0, 1, -num2),
            ZIndex = 3
        }
        local tbl7 = { Sheet = 0 }
        local createElement5 = React.createElement
        local var71 = View

        local tbl8 = {
            Size = if var1.snapPoints == nil then UDim2.fromScale(1, 0) else UDim2.new(1, 0, 0, num2 + 200),
            AutomaticSize = if var1.snapPoints == nil then Enum.AutomaticSize.Y else nil,
            onAbsoluteSizeChanged = var1.snapPoints == nil and function(arg3)
                var9(arg3.AbsoluteSize.Y - 200)
            end or nil,
            stateLayer = {
                affordance = StateLayerAffordance.None
            },
            onActivated = Dash.noop,
            testId = var1.testId,
            tag = {
                ["col items-center radius-large clip bg-surface-100"] = true,
                ["padding-top-medium"] = not hasFullBleed
            }
        }

        tbl7.Sheet = createElement5(var71, tbl8, {
            GripperContainer = React.createElement("Folder", nil, { Gripper = gripper }),
            Content = React.createElement(
                SheetContext.Provider,
                { value = var16 },
                React.createElement(ElevationOwnerScope, { owner = owner }, var1.children)
            )
        })
        tbl5.SheetContainer = createElement4(var70, tbl6, tbl7)
        local element2

        if Flags.FoundationBottomSheetOverlayShadow then
            element2 = React.createElement(View, {
                tag = "shadow-overlay-300 radius-large",
                Size = UDim2.new(1, 0, 0, num2 + 200),
                Position = UDim2.new(0, 0, 1, -num2),
                ZIndex = 2,
                testId = `{var1.testId}--shadow`
            })
        else
            element2 = React.createElement(Image, {
                Image = SHADOW_IMAGE,
                Size = UDim2.new(1, SHADOW_SIZE * 2, 0, num2 + 200 + SHADOW_SIZE * 2),
                Position = UDim2.new(-SHADOW_SIZE, 0, 1, -num2 - SHADOW_SIZE),
                ZIndex = 2,
                slice = {
                    center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
                    scale = 2
                },
                imageStyle = var3.Color.Extended.Black.Black_10
            })
        end

        tbl5.Shadow = element2
        local element3

        if Flags.FoundationBottomSheetInternalBackdrop then
            element3 = React.createElement(Backdrop, {
                transparency = transparency,
                onActivated = function()
                    var55()
                end,
                Size = UDim2.fromScale(1, 2),
                ZIndex = 1,
                testId = `{var1.testId}--backdrop`
            })
        else
            element3 = React.createElement(View, {
                Size = UDim2.fromScale(1, 2),
                Position = UDim2.fromScale(0, -0.5),
                ZIndex = 1,
                stateLayer = {
                    affordance = StateLayerAffordance.None
                },
                backgroundStyle = transparency:map(function(num4: number)
                    return {
                        Color3 = var3.Color.Common.Backdrop.Color3,
                        Transparency = math.lerp(var3.Color.Common.Backdrop.Transparency, 1, num4)
                    }
                end),
                onActivated = function()
                    var55()
                end,
                testId = `{var1.testId}--backdrop`
            })
        end

        tbl5.Backdrop = element3
        var68 = createPortal(createElement2(var69, tbl3, createElement3(str1, tbl4, tbl5)), var2)
    else
        var68 = var2
    end

    return var68
end))
