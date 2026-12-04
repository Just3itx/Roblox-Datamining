-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:02:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiFoundationParent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(SduiFoundationParent.Foundation)
local React = require(SduiFoundationParent.React)

local StatusBadge = Foundation.StatusBadge

return React.memo(function(tbl1) -- name: SduiStatusBadge
    return React.createElement(StatusBadge, {
        text = tbl1.text or "",
        variant = tbl1.variant,
        shape = tbl1.shape,
        size = tbl1.size,
        testId = tbl1.testId,
        AnchorPoint = tbl1.anchorPoint,
        LayoutOrder = tbl1.layoutOrder,
        Position = tbl1.position,
        Visible = tbl1.visible,
        ZIndex = tbl1.zIndex
    })
end)
