-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local Text = require(Foundation.Components.Text)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local joinBindables = require(Foundation.Utility.joinBindables)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function getLabelTransparency(num1: number): number -- Luacid: Inlined by compiler; 2 call sites recovered
    return math.clamp(num1 / 0.25, 0, 1)
end

local function mapOffset(arg1, func1: (...any) -> (...any), func2: ((...any) -> (...any))?) -- Luacid: Inlined by compiler; 6 call sites recovered
    return arg1:map(function(tbl1): UDim2
        local yOffset = if func2 == nil then 0 else func2(tbl1)
        return UDim2.fromOffset(func1(tbl1), yOffset)
    end)
end

local function MorphingRow(tbl1)
    local var1 = useTokens()
    local size1000 = var1.Size.Size_1000
    local size600 = var1.Size.Size_600
    local size200 = var1.Size.Size_200
    local size1400 = var1.Size.Size_1400
    local xOffset = if tbl1.showCaption then size1400 else size1000
    local yOffset = var1.Typography.CaptionSmall.FontSize * var1.Typography.CaptionSmall.LineHeight
    local var2 = (size1000 - size600) / 2
    local var3 = var2 + size600 + var1.Size.Size_100

    local value = tbl1.indicator and tbl1.indicator.value
    local bool1 = value ~= nil
    local bool2 = not (value == nil) and value >= 10
    local thicker = var1.Stroke.Thicker
    local size50 = var1.Size.Size_50
    local var4 = if bool1 then var1.Size.Size_400 else var1.Size.Size_200
    local var5 = if bool1 then var1.Size.Size_500 else var4
    local large = if bool1 then StatusIndicatorSize.Large else nil
    local badgeWidth, var7 = React.useBinding(0)
    local yOffset2 = var5 + thicker * 2
    local onAbsoluteSizeChanged = React.useCallback(function(arg1)
        local absoluteSizeX = arg1.AbsoluteSize.X
        local absoluteSizeY = arg1.AbsoluteSize.Y

        if yOffset2 > 0 and absoluteSizeY > 0 then
            absoluteSizeX = absoluteSizeX * yOffset2 / absoluteSizeY
        end
        var7(absoluteSizeX)
    end, { var7, yOffset2 })
    React.useEffect(function()
        if tbl1.indicator == nil then
            var7(0)
        end
    end, { tbl1.indicator, var7 })

    local metrics = React.useMemo(function()
        local size300 = var1.Size.Size_300
        local size100 = var1.Size.Size_100
        local var9 = size300 + size100 + size1000 / 2
        local var10 = size1000
        local var11 = if tbl1.showCaption then var3 + yOffset + size200 else size1000
        local var12 = var9 - size1000 / 2

        return React.joinBindings({ railWidth = tbl1.railWidth, progress = tbl1.collapseProgress }):map(function(tbl2)
            local railWidth = tbl2.railWidth
            local progress = tbl2.progress
            local var13 = railWidth - 2 * size300
            local boxWidth = xOffset + (1 - progress) * (var13 - xOffset)
            local boxLeft = if tbl1.showCaption then (var9 - xOffset / 2) * progress + size300 * (1 - progress) else size100 * progress
            local slotLeft = if tbl1.showCaption then var12 - boxLeft else size100 * (1 - progress)
            local glyphRight = slotLeft + var2 + size600
            local trailingRight = boxWidth - size200
            local tbl3 = {
                progress = progress,
                flowWidth = 0,
                boxWidth = 0,
                boxLeft = 0,
                height = 0,
                slotLeft = 0,
                glyphRight = 0,
                trailingRight = 0
            }

            if tbl1.showCaption then
                var13 = railWidth
            end

            tbl3.flowWidth = var13
            tbl3.boxWidth = boxWidth
            tbl3.boxLeft = boxLeft
            tbl3.height = var10 + progress * (var11 - var10)
            tbl3.slotLeft = slotLeft
            tbl3.glyphRight = glyphRight
            tbl3.trailingRight = trailingRight
            return tbl3
        end)
    end, {
        tbl1.railWidth,
        tbl1.collapseProgress,
        tbl1.showCaption,
        var1,
        size1000,
        size600,
        size200,
        xOffset,
        yOffset,
        var3,
        var2
    })

    local var10 = React.useMemo(function()
        return {
            containerSize = mapOffset(metrics, function(tbl2)
                return tbl2.flowWidth
            end, function(tbl2)
                return tbl2.height
            end),
            boxSize = mapOffset(metrics, function(tbl2)
                return tbl2.boxWidth
            end, function(tbl2)
                return tbl2.height
            end),
            boxPosition = mapOffset(metrics, function(tbl2)
                return tbl2.boxLeft
            end, nil),
            iconPosition = mapOffset(metrics, function(tbl2)
                return tbl2.slotLeft
            end, nil),
            sidePosition = mapOffset(metrics, function(tbl2)
                return tbl2.slotLeft + size1000
            end, nil),
            sideSize = joinBindables({ metrics = metrics, badgeWidth = badgeWidth }, function(tbl2)
                local metrics = tbl2.metrics

                local var10 = if tbl2.badgeWidth > 0 then tbl2.badgeWidth + size200 - thicker else 0

                return UDim2.fromOffset(math.max(0, metrics.boxWidth - (metrics.slotLeft + size1000) - var10), size1000)
            end),
            sideTransparency = metrics:map(function(tbl2): number
                return getLabelTransparency(tbl2.progress)
            end),
            captionTransparency = metrics:map(function(tbl2): number
                return getLabelTransparency(1 - tbl2.progress)
            end),
            captionPosition = mapOffset(metrics, function(tbl2)
                return tbl2.slotLeft + size1000 / 2
            end, function(_)
                return var3
            end),
            expandedIndicatorPosition = metrics:map(function(tbl2): UDim2
                return UDim2.fromOffset(tbl2.boxLeft + tbl2.trailingRight + thicker, size1000 / 2)
            end),
            collapsedIndicatorPosition = metrics:map(function(tbl2): UDim2
                local var10 = tbl2.boxLeft + tbl2.glyphRight
                if not bool1 then
                    return UDim2.fromOffset(var10 - size50, var2 + size50)
                end

                local yOffset3 = (if tbl1.showCaption then var2 - (var1.Size.Size_200 - thicker) else 0) - thicker
                if bool2 then
                    return UDim2.fromOffset(var10 + var1.Size.Size_250 + thicker * 2, yOffset3)
                end

                return UDim2.fromOffset(var10 + var1.Size.Size_50, yOffset3)
            end)
        }
    end, {
        metrics,
        size1000,
        var3,
        thicker,
        size200,
        badgeWidth,
        bool1,
        bool2,
        tbl1.showCaption,
        var1,
        var2,
        size50
    })

    local bool3 = tbl1.isResizing == true
    local bool4 = tbl1.indicator ~= nil
    local bool5 = bool4 and (bool3 or var10.sideTransparency:getValue() < 1)
    local bool6 = bool4 and (bool3 or var10.captionTransparency:getValue() < 1)

    local createElement = React.createElement
    local var11 = View
    local tbl2 = {
        Size = var10.containerSize,
        LayoutOrder = 3
    }
    local tbl3 = { Box = 0, ExpandedIndicator = 0, CollapsedIndicator = 0 }
    local createElement2 = React.createElement
    local var12 = View
    local tbl4 = {
        Position = var10.boxPosition,
        Size = var10.boxSize,
        tag = {
            ["radius-medium clip"] = true,
            ["bg-shift-200"] = tbl1.isActive
        },
        ZIndex = 2,
        onActivated = tbl1.onActivated,
        onStateChanged = tbl1.onStateChanged,
        selection = {
            Selectable = tbl1.onActivated ~= nil
        },
        stateLayer = tbl1.onActivated == nil and {
            affordance = StateLayerAffordance.None
        } or nil,
        ref = tbl1.rowRef,
        testId = `{tbl1.testId}--row`
    }
    local tbl5 = { Caption = 0, Icon = 0, Label = 0 }
    local element

    if tbl1.showCaption then
        element = React.createElement(
            View,
            {
                AnchorPoint = Vector2.new(0.5, 0),
                Position = var10.captionPosition,
                Size = UDim2.fromOffset(size1400, yOffset)
            },
            {
                Text = React.createElement(Text, {
                    Text = tbl1.text,
                    textStyle = var10.captionTransparency:map(function(transparency: number)
                        return { Transparency = transparency }
                    end),
                    tag = {
                        ["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
                        ["content-emphasis"] = tbl1.isActive,
                        ["content-default"] = not tbl1.isActive
                    },
                    testId = `{tbl1.testId}--caption`
                })
            }
        )
    else
        element = nil
    end

    tbl5.Caption = element

    tbl5.Icon = React.createElement(
        View,
        {
            Position = var10.iconPosition,
            tag = "row align-x-center align-y-center size-1000-1000"
        },
        tbl1.icon
    )
    local element2

    if tbl1.showSideLabel then
        element2 = React.createElement(
            View,
            {
                Position = var10.sidePosition,
                Size = var10.sideSize,
                tag = "row align-y-center padding-x-small"
            },
            {
                Text = React.createElement(Text, {
                    Text = tbl1.text,
                    textStyle = var10.sideTransparency:map(function(transparency: number)
                        return { Transparency = transparency }
                    end),
                    tag = {
                        ["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
                        ["content-emphasis"] = tbl1.isActive,
                        ["content-default"] = not tbl1.isActive
                    },
                    testId = `{tbl1.testId}--text`
                })
            }
        )
    else
        element2 = nil
    end

    tbl5.Label = element2
    tbl3.Box = createElement2(var12, tbl4, tbl5)
    local element3

    if bool5 then
        element3 = React.createElement(View, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = var10.expandedIndicatorPosition,
            onAbsoluteSizeChanged = onAbsoluteSizeChanged,
            ZIndex = 3,
            Size = UDim2.fromOffset(0, yOffset2),
            padding = thicker,
            tag = "auto-x",
            testId = `{tbl1.testId}--indicator-expanded`
        }, {
            Badge = React.createElement(MorphingRowIndicator, {
                indicator = tbl1.indicator,
                size = large,
                transparency = var10.sideTransparency,
                testId = `{tbl1.testId}--expanded-badge`
            })
        })
    else
        element3 = nil
    end

    tbl3.ExpandedIndicator = element3
    local var13

    if bool6 then
        local createElement3 = React.createElement
        local var14 = View

        local tbl6 = {
            AnchorPoint = if bool1 then if bool2 then Vector2.new(1, 0) else Vector2.new(0.5, 0) else Vector2.new(0.5, 0.5),
            Position = var10.collapsedIndicatorPosition,
            ZIndex = 3,
            Size = UDim2.fromOffset(0, var4 + thicker * 2),
            backgroundStyle = if tbl1.indicatorPlate == nil then nil else joinBindables({
                style = tbl1.indicatorPlate,
                fade = var10.captionTransparency
            }, function(arg1)
                return {
                    Color3 = arg1.style.Color3,
                    Transparency = blendTransparencies(arg1.style.Transparency, arg1.fade)
                }
            end),
            tag = "auto-x radius-circle",
            testId = `{tbl1.testId}--indicator-collapsed`
        }

        var13 = createElement3(var14, tbl6, {
            Badge = React.createElement(MorphingRowIndicator, {
                indicator = tbl1.indicator,
                mask = tbl1.indicatorMask,
                transparency = var10.captionTransparency,
                testId = `{tbl1.testId}--collapsed-badge`
            })
        })
    else
        var13 = nil
    end

    tbl3.CollapsedIndicator = var13
    return createElement(var11, tbl2, tbl3)
end

return MorphingRow
