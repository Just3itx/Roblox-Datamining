-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:31:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AuthCommonParent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(AuthCommonParent.React)
local UIBlox = require(AuthCommonParent.UIBlox)

local SCROLL_GAP = require(script.Parent.getMaxMiddleHeight).SCROLL_GAP

local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal

local function ScrollablePartialPageModalView(tbl1)
    local tbl2 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1
    }

    tbl2[React.Tag] = "data-testid=ScrollablePartialPageModalView"
    tbl2[React.Change.AbsoluteSize] = tbl1.onHostSizeChanged

    local createElement = React.createElement
    local str1 = "Frame"
    local tbl3 = { Modal = 0 }
    local createElement2 = React.createElement
    local var1 = PartialPageModal
    local modalProps = tbl1.modalProps
    local tbl4 = { ScrollingMiddle = 0, ScrollGap = 0 }

    local createElement3 = React.createElement
    local str2 = "ScrollingFrame"
    local tbl5 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, tbl1.visibleHeight or 0),
        AutomaticSize = if tbl1.visibleHeight == nil then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
        CanvasSize = UDim2.new(0, 0, 0, tbl1.contentHeight or 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = tbl1.scrollBarThickness,
        ScrollBarImageColor3 = tbl1.scrollBarColor,
        ScrollBarImageTransparency = tbl1.scrollBarTransparency,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        ref = tbl1.scrollingFrameRef
    }
    local tbl6 = {
        Content = React.createElement("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            ref = tbl1.contentRef,
            [React.Change.AbsoluteSize] = tbl1.onContentSizeChanged
        }, tbl1.children)
    }
    tbl4.ScrollingMiddle = createElement3(str2, tbl5, tbl6)

    tbl4.ScrollGap = if tbl1.isCapped then React.createElement("Frame", { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, SCROLL_GAP), BackgroundTransparency = 1 }) else nil
    tbl3.Modal = createElement2(var1, modalProps, tbl4)
    return createElement(str1, tbl2, tbl3)
end

return ScrollablePartialPageModalView
