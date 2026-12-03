-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local _Types = require(Foundation.Components.Types)
local useBindable = require(Foundation.Utility.useBindable)

local SliderType = require(Foundation.Enums.SliderType)

local _useSliderThumbs = require(script.Parent.useSliderThumbs)

local function useSliderValue(tbl1, numberRange: NumberRange, str1: string)
    local bool1 = tbl1.type == SliderType.Range
    local singleValue = useBindable(if tbl1.type == SliderType.Range then 0 else tbl1.value)

    local var2 = useBindable(if tbl1.type == SliderType.Range then tbl1.value else NumberRange.new(0))

    return {
        thumbs = React.useMemo(function()
            if not bool1 then
                return {{
                    value = singleValue:map(function(num1: number): number
                        return math.clamp(num1, numberRange.Min, numberRange.Max)
                    end),
                    testId = `{str1}--thumb`
                }}
            end

            return {
                {
                    value = var2:map(function(numberRange2: NumberRange)
                        return numberRange2.Min
                    end),
                    testId = `{str1}--min`
                },
                {
                    value = var2:map(function(numberRange2: NumberRange)
                        return numberRange2.Max
                    end),
                    testId = `{str1}--max`
                }
            }
        end, {
            bool1,
            var2,
            singleValue,
            numberRange.Min,
            numberRange.Max,
            str1
        }),
        onValueChanged = React.useCallback(function(num1: number, num2: number)
            if tbl1.type == SliderType.Range then
                if tbl1.onValueChanged then
                    local value = var2:getValue()
                    tbl1.onValueChanged(if num1 == 1 then NumberRange.new(num2, value.Max) else NumberRange.new(value.Min, num2))
                end
            elseif tbl1.onValueChanged then
                tbl1.onValueChanged(num2)
            end
        end, { tbl1.type, tbl1.onValueChanged, var2 }),
        singleValue = singleValue
    }
end

return useSliderValue
