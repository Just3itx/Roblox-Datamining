-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local StatusIndicator = require(Foundation.Components.StatusIndicator)
local _StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function MorphingRowIndicator(tbl1)
    local var1 = useTokens()
    local value = tbl1.indicator and tbl1.indicator.value
    local element

    if value ~= nil then
        element = React.createElement(StatusIndicator, {
            value = value,
            max = 99,
            variant = StatusIndicatorVariant.Emphasis,
            size = tbl1.size,
            mask = tbl1.mask,
            testId = tbl1.testId
        })
    elseif tbl1.indicator == nil then
        element = nil
    else
        element = React.createElement(
            StatusIndicator,
            {
                variant = StatusIndicatorVariant.Emphasis,
                mask = tbl1.mask,
                testId = tbl1.testId
            }
        )
    end
    if element == nil then
        return nil
    end

    return (React.createElement(View, {
        GroupTransparency = tbl1.transparency,
        padding = if tbl1.mask == nil then nil else var1.Stroke.Thicker,
        tag = "auto-xy"
    }, { Badge = element }))
end

return MorphingRowIndicator
