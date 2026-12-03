-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:32:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)
local ReactRoblox = require(FoundationParent.ReactRoblox)

local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local PluginPopoverParentContext = require(Foundation.Providers.StudioPanels.PluginPopoverParentContext)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverArrow = require(script.Parent.Parent.PopoverArrow)
local _Content = require(script.Parent.Parent.Content)
local PopoverContext = require(script.Parent.Parent.PopoverContext)
local PopoverShadow = require(script.Parent.Parent.PopoverShadow)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local getPanelPosition = require(script.Parent.getPanelPosition)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePanel = require(Foundation.Providers.StudioPanels.usePanel)
local usePanelsContext = require(Foundation.Providers.StudioPanels.usePanelsContext)
local useStyleSheet = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local Logger = require(Foundation.Utility.Logger)
local Radius = require(Foundation.Enums.Radius)
local _StudioUri = require(Foundation.Utility.Plugin.StudioUri)
local View = require(Foundation.Components.View)
local elevation = require(Foundation.Providers.Elevation.elevation)
local positioning = require(script.Parent.Parent.positioning)
local useArrowPosition = require(script.Parent.useArrowPosition)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local _useFloating = require(Foundation.Components.Popover.useFloating)
local usePluginAnchor = require(script.Parent.usePluginAnchor)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)

local isPointInGuiObjectBounds = require(Foundation.Utility.isPointInGuiObjectBounds)

local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope

local _Types = require(Foundation.Providers.StudioPanels.Types)
local var1 = if Flags.FoundationPluginShadowSize then Constants.PLUGIN_SHADOW_SIZE else Constants.SHADOW_SIZE
local tbl1 = {
    side = PopoverSide.Bottom,
    align = PopoverAlign.Center,
    hasArrow = true,
    radius = Radius.Medium
}

local tbl2 = {
    [Radius.Small] = "radius-small",
    [Radius.Medium] = "radius-medium",
    [Radius.Circle] = "radius-circle"
}

return React.forwardRef(function(arg1, arg2) -- name: PopoverContentPlugin
    local var2 = withDefaults(arg1, tbl1)

    local var3 = usePanelsContext()
    local var4 = React.useContext(PluginPopoverParentContext)
    local id = var4.id

    local var5 = React.useContext(PopoverContext)
    local styleSheet = useStyleSheet()
    local var7 = useTokens()

    local owner = useElevation(ElevationLayer.Popover, { stackAboveOwner = true })
    local relativeIndex = elevation.getRelativeIndex(owner)

    local var9, var10 = React.useState(nil)
    local var11 = if Flags.FoundationPopoverPluginSettleRenders then React.useRef(nil) else nil

    local var12 = if Flags.FoundationPopoverPluginSettleRenders then React.useCallback(function(current)
        var11.current = current
        var10(current)
    end, {}) else nil

    React.useImperativeHandle(arg2, function()
        return var9
    end, { var9 })

    local var13 = useOverlay()

    local var14 = React.useMemo(function(): Frame
        local popoverPluginContainer = Instance.new("Frame")
        popoverPluginContainer.Name = "PopoverPluginContainer"
        popoverPluginContainer.BackgroundTransparency = 1
        popoverPluginContainer.BorderSizePixel = 0
        popoverPluginContainer.ClipsDescendants = false
        popoverPluginContainer.Position = UDim2.fromOffset(-10000, -10000)
        return popoverPluginContainer
    end, {})
    React.useEffect(function()
        return function()
            var14:Destroy()
        end
    end, { var14 })

    local var15, var16 = React.useBinding(UDim2.new())
    local contentSize, var18 = React.useBinding(UDim2.new())
    local var19, var20 = React.useState(nil)

    local size200 = var7.Size.Size_200
    local var21 = size200 * math.sqrt(2) / 2
    local backgroundStyle = var2.backgroundStyle or var7.Color.Surface.Surface_100
    local var23 = if var2.side then var2.side else PopoverSide.Bottom
    local var24 = if var2.align then var2.align else PopoverAlign.Center
    local offset = if type(var23) ~= "table" then 0 else var23.offset
    local var6 = if type(var24) ~= "table" then 0 else var24.offset
    local position = if type(var23) == "table" then var23.position else var23

    if type(var24) == "table" then
        var24 = var24.position
    end
    local num1 = 0
    if var24 == PopoverAlign.Center then
        num1 = 0.5
    elseif var24 == PopoverAlign.End then
        num1 = 1
    end

    local anchorUri = var5.anchorUri
    local var28 = usePluginAnchor(var5.anchor, anchorUri)
    local hasArrow = not var28.isVirtual and var2.hasArrow
    local ready = var5.isOpen and var28.isReady and var4.ready
    local var29 = ready and var13 ~= nil
    local var30 = var29 and var19 == nil

    local bool1 = false
    if Flags.FoundationPopoverPluginSettleRenders then
        local var31, var32 = React.useState(false)
        if var2.keepMounted and var29 and not var31 then
            var32(true)
        end
        bool1 = var2.keepMounted == true and var31 and not var29
    end

    if Flags.FoundationPopoverPluginSettleRenders then
        React.useLayoutEffect(function()
            if not ready then
                var20(nil)
            end
        end, { ready })
    else
        React.useEffect(function()
            if not ready then
                var20(nil)
            end
        end, { ready })
    end

    local var31 = React.useCallback(function(arg3)
        if not (Flags.FoundationPopoverRecomputeContentSize or var30) then
            return
        end
        local absoluteSize = arg3.AbsoluteSize
        if absoluteSize.X > 0 and absoluteSize.Y > 0 then
            var20(absoluteSize)
        end
    end, { if Flags.FoundationPopoverRecomputeContentSize then nil else var30 })

    local var8 = if Flags.FoundationPopoverPluginSettleRenders then React.useMemo(function()
        return getPanelPosition(
            { position = position, offset = offset },
            { position = var24, offset = var6 },
            nil,
            var1,
            if hasArrow then var21 else 0
        )
    end, {
        position,
        offset,
        var24,
        var6,
        hasArrow,
        var21
    }) else React.useMemo(function()
        return getPanelPosition(var23, var2.align or PopoverAlign.Start, nil, var1, if hasArrow then var21 else 0)
    end, {
        var23,
        var2.align,
        hasArrow,
        var21
    })

    local registerPanelAsync = React.useCallback(function(arg3, arg4, func1: (...any) -> (...any), num2: number?, str1: string?, bool2: boolean?, vector2: Vector2?)
        local registerPopoverAsync = var3.registerPopoverAsync

        if not Flags.FoundationPopoverPluginFocusable then
            bool2 = nil
        end

        if not Flags.FoundationPopoverPluginPoolReclaim then
            vector2 = nil
        end

        return registerPopoverAsync(arg3, arg4, func1, num2, str1, bool2, vector2)
    end, { var3.registerPopoverAsync })

    local var34 = React.useRef(false)
    React.useEffect(function()
        if not (var2.onPressedOutside or var34.current) then
            var34.current = true
            Logger:warning(
                "PopoverContent rendered in a plugin context without onPressedOutside. In Studio, the QWidget popup will close on focus loss, but the parent's isOpen state will not update. Provide onPressedOutside to stay in sync."
            )
        end
    end, { var2.onPressedOutside })

    local onClose = React.useCallback(function()
        if not var2.onPressedOutside then
            return
        end
        if Flags.FoundationPopoverClickOutsideInGuiShadow
            and typeof(var5.anchor) == "Instance"
            and var5.anchor.GuiState ~= Enum.GuiState.Idle
        then
            return
        end

        var2.onPressedOutside()
    end, { var2.onPressedOutside, var5.anchor })

    local depth = if relativeIndex == nil then 0 else relativeIndex
    local var37 = if Flags.FoundationPopoverPluginPoolReclaim and var19 then positioning.calculatePopoverBounds(position, offset, var6, if hasArrow then var21 else 0, var19) + Vector2.new(var1 * 2, var1 * 2) else nil

    local var38 = usePanel({
        isOpen = if Flags.FoundationPopoverPluginPoolReclaim and ready then var37 ~= nil else ready,
        onClose = onClose,
        anchorUri = var28.uri,
        registerPanelAsync = registerPanelAsync,
        position = var8,
        depth = depth,
        parentPopoverId = id,
        isFocusable = if Flags.FoundationPopoverPluginFocusable then var2.isFocusable else nil,
        initialSize = if Flags.FoundationPopoverPluginPoolReclaim then var37 else nil
    })

    React.useEffect(function()
        if not Flags.FoundationPopoverClickOutsideInGuiShadow then
            return
        end

        if not (var38 and var38.container and var2.onPressedOutside) then
            return
        end
        local connection = var38.container.InputBegan:Connect(function(input: InputObject)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 or not var9 then
                return
            end

            local vector2 = Vector2.new(input.Position.X, input.Position.Y)
            if not isPointInGuiObjectBounds(var9, vector2) then
                var2.onPressedOutside()
            end
        end)
        return function()
            connection:Disconnect()
        end
    end, { var38, var9, var2.onPressedOutside })
    if not Flags.FoundationPopoverPluginSettleRenders then
        React.useLayoutEffect(function()
            if not var30 or var9 == nil then
                return
            end

            local absoluteSize = var9.AbsoluteSize
            if absoluteSize.X > 0 and absoluteSize.Y > 0 then
                var20(absoluteSize)
            end
        end, { var30, var9 })
    end

    local var39 = if Flags.FoundationPopoverPluginPoolReclaim then nil else React.useMemo(function()
        if var19 then
            return positioning.calculatePopoverBounds(position, offset, var6, if hasArrow then var21 else 0, var19) + Vector2.new(var1 * 2, var1 * 2)
        end

        return nil
    end, {
        var19,
        position,
        offset,
        var6,
        hasArrow,
        var21
    })

    local useLayoutEffect = React.useLayoutEffect
    local function func1()
        local var40 = if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39

        if var19 == nil or var40 == nil then
            var18(UDim2.new())
            var16(UDim2.new())
            return
        end

        var18(UDim2.fromOffset(var19.X, var19.Y))
        var16(UDim2.fromOffset(var40.X, var40.Y))

        if var38 then
            var38.setSizeAsync(var40)
        end
    end

    local var40 = if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39
    useLayoutEffect(func1, { var19, var40, var38 })

    local useLayoutEffect2 = React.useLayoutEffect
    local function func2()
        if bool1 and var13 then
            var14.Visible = false
            var14.Position = UDim2.fromOffset(-10000, -10000)
            var14.Parent = var13
            return
        end

        if not var29 then
            var14.Parent = nil
            return
        end

        if Flags.FoundationPopoverPluginSettleRenders then
            var14.Visible = true
        end

        local var41 = if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39

        if var38 and var41 then
            var14.AutomaticSize = Enum.AutomaticSize.None
            var14.Size = UDim2.fromOffset(var41.X, var41.Y)
            var14.Position = UDim2.new()
            var14.Parent = var38.container
            return
        end
        var14.AutomaticSize = Enum.AutomaticSize.XY
        var14.Size = UDim2.new()
        var14.Position = UDim2.fromOffset(-10000, -10000)
        var14.Parent = var13
    end

    local var41 = if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39
    useLayoutEffect2(func2, { var29, var13, var38, var41, var14, bool1, var2.keepMounted })

    if Flags.FoundationPopoverPluginSettleRenders then
        React.useLayoutEffect(function()
            local current = var11.current
            if not var30 or current == nil then
                return
            end

            local absoluteSize = current.AbsoluteSize
            if absoluteSize.X > 0 and absoluteSize.Y > 0 then
                var20(absoluteSize)
            end
        end, { var30, var9 })
    end

    local anchor = if var28.isVirtual or typeof(var5.anchor) ~= "Instance" then nil else var5.anchor
    local var17 = useArrowPosition(contentSize, position, var2.radius, num1, var21, anchor)
    local bool2 = not (var38 == nil) and (if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39) ~= nil
    local var43 = var29 or bool1

    local value = React.useMemo(function()
        return {
            id = if var38 then var38.popoverId else nil,
            ready = bool2
        }
    end, { var38, bool2 })

    local var45

    if var43 and var14 then
        local createPortal = ReactRoblox.createPortal
        local createElement = React.createElement
        local fragment = React.Fragment
        local var46 = nil
        local tbl3 = {
            StyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet }),
            Container = 0
        }

        local createElement2 = React.createElement
        local var47 = View
        local tbl4 = {
            AutomaticSize = if (if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39) == nil then Enum.AutomaticSize.XY else nil,
            Size = 0,
            testId = 0
        }

        if (if Flags.FoundationPopoverPluginPoolReclaim then var37 else var39) == nil then
            var15 = nil
        end

        tbl4.Size = var15

        tbl4.testId = `{var5.testId}--container`
        local tbl5 = {
            Shadow = React.createElement(PopoverShadow, {
                contentSize = contentSize,
                position = UDim2.fromOffset(var1 / 2, var1 / 2 + (if Flags.FoundationPluginShadowSize then 0 else 2)),
                radiusTag = tbl2[var2.radius],
                ZIndex = 1,
                testId = `{var5.testId}--shadow`
            }),
            Arrow = if hasArrow then React.createElement(PopoverArrow, {
                size = size200,
                position = var17,
                ZIndex = 2,
                backgroundStyle = backgroundStyle,
                testId = `{var5.testId}--arrow`
            }) else nil,
            Content = 0
        }

        local createElement3 = React.createElement
        local var48 = View
        local tbl6 = {
            tag = `auto-xy {tbl2[var2.radius]}`,
            Position = UDim2.fromOffset(var1, var1),
            ref = 0,
            onAbsoluteSizeChanged = 0,
            backgroundStyle = 0,
            ZIndex = 3,
            testId = 0
        }

        if not Flags.FoundationPopoverPluginSettleRenders then
            var12 = var10
        end

        tbl6.ref = var12

        if bool1 then
            var31 = nil
        end

        tbl6.onAbsoluteSizeChanged = var31
        tbl6.backgroundStyle = backgroundStyle

        tbl6.testId = `{var5.testId}--content`
        tbl5.Content = createElement3(
            var48,
            tbl6,
            React.createElement(
                PluginPopoverParentContext.Provider,
                { value = value },
                {
                    Nested = React.createElement(ElevationOwnerScope, { owner = owner }, var2.children)
                }
            )
        )
        tbl3.Container = createElement2(var47, tbl4, tbl5)
        var45 = createPortal(createElement(fragment, var46, tbl3), var14)
    else
        var45 = nil
    end

    return React.createElement(React.Fragment, nil, { Anchor = var28.element, Panel = var45 })
end)
