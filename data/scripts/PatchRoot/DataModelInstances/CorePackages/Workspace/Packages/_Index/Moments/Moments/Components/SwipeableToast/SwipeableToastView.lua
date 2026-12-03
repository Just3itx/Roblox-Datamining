-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent
local React = require(MomentsParent.React)

local function SwipeableToastView(tbl1)
    local createElement = React.createElement
    local tbl2 = {
        [React.Tag] = "data-testid=SwipeableToastView",
        ref = tbl1.scrollerRef,
        Position = tbl1.scrollerPosition,
        Size = tbl1.scrollerSize,
        CanvasSize = tbl1.canvasSize,
        ScrollingEnabled = tbl1.scrollingEnabled,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        ScrollBarThickness = 0,
        ClipsDescendants = false,
        Selectable = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = tbl1.ZIndex,
        [React.Change.CanvasPosition] = tbl1.onCanvasPositionChanged
    }
    local tbl3 = {
        Card = React.createElement("Frame", {
            [React.Tag] = "data-testid=SwipeableToastCard",
            Position = tbl1.cardPosition,
            Size = UDim2.fromOffset(tbl1.cardWidth, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Visible = tbl1.cardVisible,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            [React.Change.AbsoluteSize] = tbl1.onCardSizeChanged
        }, {
            Content = tbl1.card
        })
    }
    return createElement("ScrollingFrame", tbl2, tbl3)
end

return SwipeableToastView
