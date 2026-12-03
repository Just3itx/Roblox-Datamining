-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local Flags = require(Foundation.Utility.Flags)
local SizeAnchor = require(script.Parent.SizeAnchor)
local View = require(Foundation.Components.View)
local calculateSliderValueFraction = require(script.Parent.calculateSliderValueFraction)

local _useSliderVariants = require(script.Parent.useSliderVariants)

local _useSliderThumbs = require(script.Parent.useSliderThumbs)

local function SliderTrack(tbl1)
    local createElement = React.createElement
    local var1 = View
    local tbl2 = {
        tag = tbl1.bar.tag,
        Size = if tbl1.isVertical then UDim2.new(0, tbl1.bar.height, 1, 0) else UDim2.new(1, 0, 0, tbl1.bar.height),
        testId = `{tbl1.testId}--bar`
    }

    local tbl3 = {
        Fill = React.createElement(
            View,
            {
                tag = tbl1.fill.tag,
                AnchorPoint = if tbl1.isRange or not tbl1.isVertical then nil else Vector2.new(0, 1),
                Position = if tbl1.isRange then tbl1.thumbSpan:map(function(arg1)
                    return arg1.Position
                end) elseif tbl1.isVertical then UDim2.fromScale(0, 1) else nil,
                Size = if tbl1.isRange then tbl1.thumbSpan:map(function(arg1)
                    return arg1.Size
                end) else tbl1.singleValue:map(function(num1: number): UDim2
                    local sliderValueFraction = calculateSliderValueFraction(num1, tbl1.range)
                    if tbl1.isVertical then
                        return UDim2.fromScale(1, sliderValueFraction)
                    end

                    return UDim2.fromScale(sliderValueFraction, 1)
                end),
                testId = `{tbl1.testId}--fill`
            },
            {
                SizeAnchor = if Flags.FoundationSliderAutoSizeFix then React.createElement(SizeAnchor) else nil
            }
        )
    }

    return createElement(var1, tbl2, tbl3)
end

return SliderTrack
