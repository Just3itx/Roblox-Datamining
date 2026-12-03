-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local _Types = require(Foundation.Components.Types)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)

local _Tokens = require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(arg1)
    local common = {
        container = { tag = "col gap-small auto-y" },
        field = {
            tag = "size-full-600 radius-small",
            backgroundStyle = {
                Color3 = arg1.Color.Extended.White.White_100.Color3,
                Transparency = 0.001
            },
            cursor = {
                radius = UDim.new(0, arg1.Radius.Small),
                offset = arg1.Stroke.Thick,
                borderWidth = arg1.Stroke.Thick
            }
        },
        textBox = {
            tag = "text-body-small text-align-x-left text-align-y-center gui-object-defaults"
        },
        suffix = { tag = "auto-xy text-body-small" },
        fill = {
            filledStyle = arg1.Color.Shift.Shift_300,
            unfilledStyle = arg1.Color.Shift.Shift_200
        }
    }

    local disabledStyle = getDisabledStyle(arg1.Color.Content.Default, true)
    return {
        common = common,
        stroke = {
            [true] = {
                field = { tag = "stroke-standard stroke-position-inner stroke-system-emphasis" }
            },
            [false] = {}
        },
        content = {
            [true] = {
                textBox = { tag = "content-emphasis" },
                suffix = { tag = "content-default" }
            },
            [false] = {
                textBox = { tag = "content-default" },
                suffix = { tag = "content-muted" }
            }
        },
        disabled = {
            textBox = {
                TextColor3 = disabledStyle.Color3,
                TextTransparency = disabledStyle.Transparency
            },
            suffix = {
                textStyle = getDisabledStyle(arg1.Color.Content.Muted, true)
            },
            fill = {
                filledStyle = getDisabledStyle(common.fill.filledStyle, true),
                unfilledStyle = getDisabledStyle(common.fill.unfilledStyle, true)
            }
        }
    }
end

return function(arg1, bool1: boolean, bool2: boolean)
    local var1 = VariantsContext.useVariants("InputSlider", variantsFactory, arg1)
    return composeStyleVariant(var1.common, var1.stroke[bool1], if bool2 then var1.disabled else var1.content[bool1])
end
