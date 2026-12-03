-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:22:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local Knob = require(Foundation.Components.Knob)
local _Types = require(Foundation.Components.Types)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local _InputSize = require(Foundation.Enums.InputSize)

local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

local _useSliderVariants = require(script.Parent.useSliderVariants)

local value = {
    colorNamespace = ColorNamespace.Inverse
}

local function SliderKnob(tbl2)
    local style = React.useMemo(function()
        if tbl2.isVisible then
            if tbl2.isDragging then
                return tbl2.variant.dragStyle
            end

            return tbl2.variant.style
        end

        return {
            Color3 = tbl2.variant.style.Color3,
            Transparency = 1
        }
    end, {
        tbl2.variant.style,
        tbl2.variant.dragStyle,
        tbl2.isVisible,
        tbl2.isDragging
    })
    local stroke = React.useMemo(function(): {Color: any, Thickness: any, Transparency: number}?
        if not tbl2.variant.stroke then
            return nil
        end
        return {
            Color = tbl2.variant.stroke.Color,
            Thickness = tbl2.variant.stroke.Thickness,
            Transparency = blendTransparencies(
                if typeof(tbl2.variant.stroke.Transparency) == "number" then tbl2.variant.stroke.Transparency else nil,
                if tbl2.isVisible then 0 else 1
            )
        }
    end, { tbl2.variant.stroke, tbl2.isVisible })

    return React.createElement(PresentationContext.Provider, { value = value }, {
        Knob = React.createElement(
            Knob,
            {
                size = tbl2.size,
                style = style,
                stroke = stroke,
                hasShadow = tbl2.variant.hasShadow,
                testId = tbl2.testId
            }
        )
    })
end
return SliderKnob
