-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
local _Types = require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local getStatusIndicatorMaskWidth = require(Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth)
local getStatusIndicatorSize = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local joinBindables = require(Foundation.Utility.joinBindables)
local useIconButtonIndicatorVariants = require(script.Parent.useIconButtonIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local _ControlState = require(Foundation.Enums.ControlState)
local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
local InputSize = require(Foundation.Enums.InputSize)
local _StateLayerMode = require(Foundation.Enums.StateLayerMode)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)

return React.memo(function(tbl1) -- name: IconButtonIndicator
    local var1 = useTokens()
    local indicator = tbl1.indicator

    local bool1 = tbl1.buttonVariant ~= ButtonVariant.Utility
    local bool2 = if indicator.isOverMedia ~= nil then indicator.isOverMedia else tbl1.buttonVariant == ButtonVariant.OverMedia
    local var2 = indicator.type or IconButtonIndicatorType.Activity
    local value = if var2 == IconButtonIndicatorType.Activity and (tbl1.buttonSize == InputSize.Medium or tbl1.buttonSize == InputSize.Large) then indicator.value else nil
    local var3 = useIconButtonIndicatorVariants(var1, tbl1.buttonSize, bool1, tbl1.isCircular, var2, value ~= nil, bool2)

    local xOffset = math.round(var3.offset)

    local var4 = getStatusIndicatorSize(var1, var3.size, value ~= nil) / 2 + getStatusIndicatorMaskWidth(var1)
    local num1 = math.min(tbl1.buttonRadius, tbl1.buttonHalfSize)
    local var5 = (tbl1.buttonHalfSize - num1) * math.sqrt(2) + num1
    local bool3 = xOffset + var4 <= tbl1.buttonHalfSize and xOffset * math.sqrt(2) + var4 <= var5
    local controlState = if bool1 or not bool3 then nil else tbl1.controlState
    local mask = if bool2 then nil else indicator.mask or var1.Color.Surface.Surface_0

    local var6 = React.useMemo(function()
        if mask == nil or controlState == nil then
            return mask
        end
        return joinBindables({
            mask = mask,
            state = controlState,
            mode = tbl1.stateLayerMode
        }, function(arg1)
            return blendColors(arg1.mask, getStateLayerStyle(var1, arg1.mode, arg1.state))
        end)
    end, {
        var1,
        mask,
        controlState,
        tbl1.stateLayerMode
    })
    local vector2 = Vector2.new(0.5, 0.5)
    local uDim2 = UDim2.new(0.5, xOffset, 0.5, xOffset * var3.verticalDirection)
    local testId = `{tbl1.testId}--indicator`

    if value == nil then
        return (React.createElement(StatusIndicator, {
            variant = StatusIndicatorVariant.Emphasis,
            size = var3.size,
            mask = var6,
            AnchorPoint = vector2,
            Position = uDim2,
            ZIndex = 2,
            testId = testId
        }))
    end

    return (React.createElement(StatusIndicator, {
        value = value,
        max = indicator.max,
        variant = StatusIndicatorVariant.Emphasis,
        size = var3.size,
        mask = var6,
        AnchorPoint = vector2,
        Position = uDim2,
        ZIndex = 2,
        testId = testId
    }))
end)
