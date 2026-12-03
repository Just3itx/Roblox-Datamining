-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local Constants = require(Foundation.Constants)
local InternalSlider = require(Foundation.Components.InternalSlider)
local SliderKnob = require(Foundation.Components.InternalSlider.SliderKnob)
local SliderTrack = require(Foundation.Components.InternalSlider.SliderTrack)
local Text = require(Foundation.Components.Text)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local useIconSize = require(Foundation.Utility.useIconSize)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useSliderValue = require(Foundation.Components.InternalSlider.useSliderValue)
local useSliderVariants = require(Foundation.Components.InternalSlider.useSliderVariants)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local DataSliderAccessory = require(script.Parent.DataSliderAccessory)
local getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)

local IconSize = require(Foundation.Enums.IconSize)

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)

local InputSize = require(Foundation.Enums.InputSize)

local SliderType = require(Foundation.Enums.SliderType)

local SliderVariant = require(Foundation.Enums.SliderVariant)

local Visibility = require(Foundation.Enums.Visibility)

local function hasContent(tbl1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return not (tbl1 == nil) and (tbl1.text ~= nil or tbl1.icon ~= nil)
end

local tbl1 = {
    accessoryPlacement = DataSliderAccessoryPlacement.Bottom,
    range = NumberRange.new(0, 1),
    size = InputSize.Medium,
    width = UDim.new(1, 0),
    isDisabled = false,
    isContained = false,
    knobVisibility = Visibility.Auto,
    testId = "--foundation-data-slider"
}

return React.forwardRef(function(arg1, ref) -- name: DataSlider
    local var1 = withDefaults(arg1, tbl1)
    local isRange = arg1.type == SliderType.Range
    local accessoryPlacement = var1.accessoryPlacement
    local isSides = accessoryPlacement == DataSliderAccessoryPlacement.Sides
    local var2 = useTokens()
    local var3 = useSliderVariants(var2, var1.size, SliderVariant.Standard, false)
    local var4 = useSliderValue(arg1, var1.range, var1.testId)

    local var5 = useTextSize(if isSides and var1.leading then var1.leading.text else nil, var2.Typography.LabelMedium)

    local var6 = useTextSize(if isSides and var1.trailing then var1.trailing.text else nil, var2.Typography.LabelMedium)
    local var7 = useIconSize(IconSize.Medium, true)
    local textMinTrackWidth = useScaledValue(200)

    local var9, var10 = React.useState(nil)

    local var11, var12 = React.useState(1)
    local leading = if hasContent(var1.leading) then var1.leading else nil
    local trailing = if hasContent(var1.trailing) then var1.trailing else nil
    local accessories = {}
    local tbl3 = { leading, trailing }
    local tbl4 = { var5, var6 }
    for i = 1, 2 do
        local var13 = tbl3[i]
        if not var13 then
            continue
        end

        local var14 = tbl4[i]
        table.insert(
            accessories,
            {
                hasText = var13.text ~= nil,
                hasIcon = var13.icon ~= nil,
                textWidth = if var14 then var14.X else nil
            }
        )
    end

    local form = if var9 then if #accessories > 0 then getDataSliderAccessoryForm({
        width = var9 / var11,
        textMinTrackWidth = textMinTrackWidth,
        accessoryMinTrackWidth = var2.Size.Size_3000,
        isSides = isSides,
        gap = var2.Gap.Small,
        iconWidth = var7.X.Offset,
        accessories = accessories
    }) else "Text" else "Text"

    local onAbsoluteSizeChanged = React.useCallback(function(arg2)
        var10(arg2.AbsoluteSize.X)
        if var1.onAbsoluteSizeChanged then
            var1.onAbsoluteSizeChanged(arg2)
        end
    end, { var1.onAbsoluteSizeChanged })

    local offset = getKnobSize(var2, var1.size).Y.Offset
    local var8 = React.useCallback(function(arg2)
        if offset > 0 and arg2.AbsoluteSize.Y > 0 then
            var12(arg2.AbsoluteSize.Y / offset)
        end
    end, { offset })

    local renderThumb = React.useCallback(function(num1: number, arg2)
        return React.createElement(SliderKnob, {
            size = var1.size,
            variant = var3.knob,
            isVisible = arg2.isVisible,
            isDragging = arg2.isDragging,
            testId = `{var4.thumbs[num1].testId}--knob`
        })
    end, { var1.size, var3, var4.thumbs })

    local renderTrack = React.useCallback(function(thumbSpan)
        return React.createElement(SliderTrack, {
            bar = var3.bar,
            fill = var3.fill,
            isRange = isRange,
            thumbSpan = thumbSpan,
            singleValue = var4.singleValue,
            range = var1.range,
            isVertical = false,
            testId = var1.testId
        })
    end, {
        var1.range,
        var1.testId,
        isRange,
        var4.singleValue,
        var3
    })

    local element = React.createElement(InternalSlider, {
        thumbs = var4.thumbs,
        onValueChanged = var4.onValueChanged,
        renderThumb = renderThumb,
        renderTrack = renderTrack,
        range = var1.range,
        step = var1.step,
        size = var1.size,
        isDisabled = var1.isDisabled,
        isContained = var1.isContained,
        knobVisibility = var1.knobVisibility,
        onDragStarted = var1.onDragStarted,
        onDragEnded = var1.onDragEnded,
        onAbsoluteSizeChanged = var8,
        LayoutOrder = 2,
        testId = `{var1.testId}--slider`
    })
    local element2

    if leading and form ~= "Hidden" then
        element2 = React.createElement(DataSliderAccessory, {
            text = leading.text,
            icon = if typeof(leading.icon) == "table" then leading.icon.name else leading.icon,
            iconVariant = if typeof(leading.icon) == "table" then leading.icon.variant else nil,
            form = form,
            placement = accessoryPlacement,
            position = "Leading",
            isDisabled = var1.isDisabled,
            LayoutOrder = 1,
            testId = `{var1.testId}--leading`
        })
    else
        element2 = nil
    end

    local element3

    if trailing and form ~= "Hidden" then
        element3 = React.createElement(DataSliderAccessory, {
            text = trailing.text,
            icon = if typeof(trailing.icon) == "table" then trailing.icon.name else trailing.icon,
            iconVariant = if typeof(trailing.icon) == "table" then trailing.icon.variant else nil,
            form = form,
            placement = accessoryPlacement,
            position = "Trailing",
            isDisabled = var1.isDisabled,
            LayoutOrder = 3,
            testId = `{var1.testId}--trailing`
        })
    else
        element3 = nil
    end

    local bool3 = not (var1.label == nil or var1.label == "") and accessoryPlacement ~= DataSliderAccessoryPlacement.Top
    local bool4 = not isSides and (element2 ~= nil or element3 ~= nil)

    local var18 = withCommonProps(var1, { tag = "col gap-xsmall auto-y", Size = UDim2.new(var1.width, UDim.new()), ref = ref })

    var18.onAbsoluteSizeChanged = onAbsoluteSizeChanged

    local createElement = React.createElement
    local var19 = View
    local tbl5 = { Label = 0, Track = 0, Accessories = 0 }
    local element4

    if bool3 then
        element4 = React.createElement(View, {
            tag = "size-full-0 auto-y padding-bottom-small",
            GroupTransparency = if var1.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
            LayoutOrder = 1,
            testId = `{var1.testId}--label-container`
        }, {
            Text = React.createElement(Text, {
                Text = var1.label,
                tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                testId = `{var1.testId}--label`
            })
        })
    else
        element4 = nil
    end

    tbl5.Label = element4

    if isSides then
        element = React.createElement(View, {
            tag = "row align-y-center gap-small size-full-0 auto-y",
            LayoutOrder = 2
        }, {
            Leading = element2,
            Slider = React.createElement(View, { tag = "fill auto-y", LayoutOrder = 2 }, { Slider = element }),
            Trailing = element3
        })
    end

    tbl5.Track = element

    tbl5.Accessories = if bool4 then React.createElement(View, {
        tag = "row gap-xsmall size-full-0 auto-y",
        LayoutOrder = if accessoryPlacement == DataSliderAccessoryPlacement.Top then 1 else 3
    }, { Leading = element2, Trailing = element3 }) else nil
    return createElement(var19, var18, tbl5)
end)
