-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:02:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiFoundationParent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(SduiFoundationParent.Foundation)
local React = require(SduiFoundationParent.React)

local ChipSize = Foundation.Enums.ChipSize
local Rating = Foundation.Rating
local RatingValue = Foundation.Enums.RatingValue

local function noop() end

return React.memo(function(tbl1) -- name: SduiRating
    return React.createElement(Rating, {
        text = tbl1.text or "",
        size = if tbl1.size then ChipSize[tbl1.size] else nil,
        value = tbl1.value or RatingValue.None,
        onThumbUp = tbl1.onThumbUp or noop,
        onThumbDown = tbl1.onThumbDown or noop,
        Selectable = tbl1.selectable,
        testId = tbl1.testId,
        AnchorPoint = tbl1.anchorPoint,
        LayoutOrder = tbl1.layoutOrder,
        Position = tbl1.position,
        Visible = tbl1.visible,
        ZIndex = tbl1.zIndex
    })
end)
