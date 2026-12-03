-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent
local React = require(FoundationParent.React)

local _Types = require(Foundation.Components.Types)
local useTokens = require(Foundation.Providers.Style.useTokens)

local Image = require(Foundation.Components.Image)
local InternalSlider = require(Foundation.Components.InternalSlider)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)

local ColorSliderType = require(Foundation.Enums.ColorSliderType)
local InputSize = require(Foundation.Enums.InputSize)
local Visibility = require(Foundation.Enums.Visibility)

local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local colorSequence = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
    ColorSequenceKeypoint.new(1 / 6, Color3.new(1, 1, 0)),
    ColorSequenceKeypoint.new(1 / 3, Color3.new(0, 1, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 1)),
    ColorSequenceKeypoint.new(2 / 3, Color3.new(0, 0, 1)),
    ColorSequenceKeypoint.new(5 / 6, Color3.new(1, 0, 1)),
    ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))
})

local numberSequence = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })

local function createAlphaGradient(color3: Color3): ColorSequence
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, color3), ColorSequenceKeypoint.new(1, color3) })
end

local tbl1 = {
    type = ColorSliderType.Hue,
    baseColor = React.createBinding(Color3.new(1, 1, 1)),
    isDisabled = false,
    testId = "--foundation-color-slider"
}

local function ColorSlider(arg1)
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()
    local value = useBindable(var1.value)
    local bool1 = var1.type == ColorSliderType.Alpha

    local style = React.useMemo(function()
        if not bool1 then
            return (value:map(function(hue: number)
                return {
                    Color3 = Color3.fromHSV(hue, 1, 1),
                    Transparency = 0
                }
            end))
        end

        return (React.joinBindings({ baseColor = var1.baseColor, value = value }):map(function(arg2)
            return {
                Color3 = arg2.baseColor,
                Transparency = 1 - arg2.value
            }
        end))
    end, { bool1, value, var1.baseColor })

    local thumbs = React.useMemo(function()
        return {{
            value = value:map(function(num1: number): number
                return math.clamp(num1, 0, 1)
            end),
            testId = `{var1.testId}--thumb`
        }}
    end, { value, var1.testId })

    local onValueChanged = React.useCallback(function(_: number, num1: number)
        if var1.onValueChanged then
            var1.onValueChanged(num1)
        end
    end, { var1.onValueChanged })

    local renderThumb = React.useCallback(function(_: number, _)
        return React.createElement(Knob, {
            size = InputSize.Medium,
            style = style,
            stroke = {
                Color = var2.Color.System.Contrast.Color3,
                Thickness = var2.Stroke.Thicker,
                Transparency = var2.Color.System.Contrast.Transparency
            },
            hasShadow = true,
            testId = `{var1.testId}--knob`
        })
    end, { style, var1.testId, var2 })

    local element

    if bool1 then
        element = React.createElement(View, {
            tag = "size-full-400 position-center-center anchor-center-center radius-circle",
            ClipsDescendants = true,
            testId = `{var1.testId}--track`
        }, {
            Checkerboard = React.createElement(Image, {
                Image = "component_assets/checkerboard_12",
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.fromOffset(var2.Size.Size_400, var2.Size.Size_400),
                cornerRadius = UDim.new(1, 0),
                tag = "size-full",
                ZIndex = 1
            }),
            GradientOverlay = React.createElement(View, {
                tag = "size-full",
                backgroundStyle = {
                    Color3 = Color3.new(1, 1, 1),
                    Transparency = 0
                },
                cornerRadius = UDim.new(1, 0),
                ZIndex = 2
            }, {
                Gradient = React.createElement("UIGradient", { Color = var1.baseColor:map(createAlphaGradient), Transparency = numberSequence })
            })
        })
    else
        element = React.createElement(View, {
            tag = "size-full-400 position-center-center anchor-center-center radius-circle",
            backgroundStyle = var2.Color.Extended.White.White_100,
            testId = `{var1.testId}--track`
        }, {
            Gradient = React.createElement("UIGradient", { Color = colorSequence })
        })
    end

    return React.createElement(
        InternalSlider,
        withCommonProps(var1, {
            thumbs = thumbs,
            onValueChanged = onValueChanged,
            renderThumb = renderThumb,
            size = InputSize.Medium,
            isDisabled = var1.isDisabled,
            isContained = true,
            knobVisibility = Visibility.Always,
            onDragStarted = var1.onDragStarted,
            onDragEnded = var1.onDragEnded
        }),
        { Track = element }
    )
end

return ColorSlider
