-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:32:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AuthCommonParent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(AuthCommonParent.React)
local Foundation = require(AuthCommonParent.Foundation)
local UserInputService = game:GetService("UserInputService")

local _ScrollablePartialPageModalView = require(script.Parent.ScrollablePartialPageModalView)
local getMaxMiddleHeight = require(script.Parent.getMaxMiddleHeight).getMaxMiddleHeight

local function useScrollablePartialPageModalViewModel(arg1)
    local contentHeight, var2 = React.useState(nil)
    local onContentSizeChanged = React.useCallback(function(arg2)
        var2(arg2.AbsoluteSize.Y)
    end, {})

    local var4, var5 = React.useState(nil)
    local onHostSizeChanged = React.useCallback(function(arg2)
        var5(if arg2.AbsoluteSize.Y > 0 then arg2.AbsoluteSize.Y else nil)
    end, {})

    local var7 = Foundation.Hooks.useTokens()
    local scrollingFrameRef = React.useRef(nil)
    local contentRef = React.useRef(nil)

    local tbl1 = {
        screenSize = arg1.screenSize,
        buttonStackProps = arg1.buttonStackProps
    }
    local maxMiddleHeight = getMaxMiddleHeight(tbl1, var4)

    local position = arg1.position
    local bool1 = not (position == nil or arg1.anchorPoint == nil) and arg1.anchorPoint.Y == 1

    if position and bool1 then
        var4 = position.Y.Scale * (var4 or arg1.screenSize.Y) + position.Y.Offset
    end

    local visibleHeight = if contentHeight == nil then nil else math.min(contentHeight, getMaxMiddleHeight(tbl1, var4))
    local isCapped = not (visibleHeight == nil or contentHeight == nil) and visibleHeight < contentHeight
    local onMaxMiddleHeightChanged = arg1.onMaxMiddleHeightChanged
    React.useEffect(function()
        if onMaxMiddleHeightChanged then
            onMaxMiddleHeightChanged(maxMiddleHeight)
        end
    end, { maxMiddleHeight, onMaxMiddleHeightChanged })

    React.useEffect(function()
        local current = scrollingFrameRef.current
        local current2 = contentRef.current
        local textBox = UserInputService:GetFocusedTextBox()
        if not bool1
            or not isCapped
            or not visibleHeight
            or not contentHeight
            or not current
            or not current2
            or not textBox
            or not textBox:IsDescendantOf(current2)
        then
            return
        end

        local textBox2 = textBox

        while textBox.Parent and textBox.Parent ~= current2 and textBox.Parent.Parent ~= current2 and textBox.Parent:IsA("GuiObject") do
            textBox = textBox.Parent
        end
        local var11 = textBox2.AbsolutePosition.Y - current2.AbsolutePosition.Y
        local var12 = var11 + textBox2.AbsoluteSize.Y
        local var13 = textBox.AbsolutePosition.Y - current2.AbsolutePosition.Y
        local var14 = var13 + textBox.AbsoluteSize.Y
        local canvasPositionY = current.CanvasPosition.Y

        if canvasPositionY + visibleHeight < var14 then
            canvasPositionY = math.min(var14 - visibleHeight, var11)
        elseif var13 < canvasPositionY then
            canvasPositionY = math.max(var13, var12 - visibleHeight)
        end
        current.CanvasPosition = Vector2.new(0, math.clamp(canvasPositionY, 0, contentHeight - visibleHeight))
    end, {
        bool1,
        isCapped,
        visibleHeight,
        contentHeight
    })

    local tbl2 = { arg1.scrollResetKey or arg1.title }

    React.useEffect(function()
        local current = scrollingFrameRef.current
        if current then
            current.CanvasPosition = Vector2.zero
        end
    end, tbl2)

    local modalProps = table.clone(arg1)
    modalProps.children = nil
    modalProps.onMaxMiddleHeightChanged = nil
    modalProps.scrollResetKey = nil

    return {
        modalProps = modalProps,
        children = arg1.children,
        visibleHeight = visibleHeight,
        contentHeight = contentHeight,
        isCapped = isCapped,
        scrollBarThickness = var7.Size.Size_150,
        scrollBarColor = var7.Color.Shift.Shift_400.Color3,
        scrollBarTransparency = var7.Color.Shift.Shift_400.Transparency,
        scrollingFrameRef = scrollingFrameRef,
        contentRef = contentRef,
        onHostSizeChanged = onHostSizeChanged,
        onContentSizeChanged = onContentSizeChanged
    }
end

return useScrollablePartialPageModalViewModel
