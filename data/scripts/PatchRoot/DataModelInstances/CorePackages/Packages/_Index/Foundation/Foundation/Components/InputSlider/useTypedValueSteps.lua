-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local calculateAdjacentStepValue = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local formatInputSliderValue = require(script.Parent.formatInputSliderValue)

local Services = require(Foundation.Utility.Wrappers.Services)

local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)

local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)

local function parseTypedValue(text: string): number? -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = tonumber(text)

    return if var1 == var1 then var1 else nil
end

local function getArrowKeyDirection(keyCode: Enum.KeyCode) -- Luacid: Inlined by compiler; 1 call site recovered
    if keyCode == Enum.KeyCode.Up then
        return SliderStepDirection.Increment
    end

    if keyCode == Enum.KeyCode.Down then
        return SliderStepDirection.Decrement
    end

    return nil
end

local function useTypedValueSteps(tbl1)
    local var1 = React.useCallback(function(arg1, increment)
        local value = tbl1.getValue()
        local var1 = if arg1.Text ~= formatInputSliderValue(value) then parseTypedValue(arg1.Text) else nil

        if var1 then
            value = math.clamp(var1, tbl1.range.Min, tbl1.range.Max)
        end

        local adjacentStepValue = if tbl1.step then calculateAdjacentStepValue(value, increment, tbl1.range, tbl1.step) else math.clamp(
            value + (if increment == SliderStepDirection.Increment then tbl1.defaultStep else -tbl1.defaultStep),
            tbl1.range.Min,
            tbl1.range.Max
        )
        local var2 = formatInputSliderValue(adjacentStepValue)
        arg1.Text = var2
        arg1.CursorPosition = utf8.len(var2) + 1
        arg1.SelectionStart = -1
        tbl1.changeValue(adjacentStepValue, OnChangeCallbackReason.Keyboard)
    end, {
        tbl1.getValue,
        tbl1.changeValue,
        tbl1.range,
        tbl1.step,
        tbl1.defaultStep
    })
    React.useEffect(function()
        if not tbl1.isTyping or tbl1.isDisabled then
            return
        end

        local connection = Services.UserInputService.InputBegan:Connect(function(input: InputObject)
            local arrowKeyDirection = getArrowKeyDirection(input.KeyCode)
            local current = tbl1.textBoxRef.current
            if arrowKeyDirection ~= nil and current ~= nil and current:IsFocused() then
                var1(current, arrowKeyDirection)
            end
        end)
        return function()
            connection:Disconnect()
        end
    end, {
        tbl1.isTyping,
        tbl1.isDisabled,
        tbl1.textBoxRef,
        var1
    })
end
return useTypedValueSteps
