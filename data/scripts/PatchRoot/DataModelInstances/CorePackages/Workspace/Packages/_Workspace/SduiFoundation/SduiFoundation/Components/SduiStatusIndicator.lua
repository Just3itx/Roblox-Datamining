-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:02:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiFoundationParent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(SduiFoundationParent.Foundation)
local React = require(SduiFoundationParent.React)

local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

return React.memo(function(tbl1) -- name: SduiStatusIndicator
    local variant = if tbl1.variant then StatusIndicatorVariant[tbl1.variant] else nil
    local value = tbl1.value
    if value ~= nil then
        return React.createElement(StatusIndicator, {
            variant = variant,
            value = value,
            max = tbl1.max,
            size = tbl1.size,
            mask = tbl1.mask,
            testId = tbl1.testId,
            AnchorPoint = tbl1.anchorPoint,
            LayoutOrder = tbl1.layoutOrder,
            Position = tbl1.position,
            Visible = tbl1.visible,
            ZIndex = tbl1.zIndex
        })
    end

    return React.createElement(StatusIndicator, {
        variant = variant,
        shape = tbl1.shape,
        size = tbl1.size,
        mask = tbl1.mask,
        testId = tbl1.testId,
        AnchorPoint = tbl1.anchorPoint,
        LayoutOrder = tbl1.layoutOrder,
        Position = tbl1.position,
        Visible = tbl1.visible,
        ZIndex = tbl1.zIndex
    })
end)
