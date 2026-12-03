-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:32:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local React = require(scriptParentParent.React)
local ReactRoblox = require(scriptParentParent.ReactRoblox)

local _Types = require(scriptParent.Types)
local useWindowController = require(scriptParent.Hooks.useWindowController)

local tbl1 = { bottom = 0, left = 0, right = 0, top = 0 }

local function Window(arg1)
    local var1 = arg1.boundsInsets or tbl1
    local var2 = useWindowController(arg1)
    local var3 = React.useRef(nil)
    local var4

    if arg1.draggable == false then
        var4 = nil
    else
        var4 = React.createElement("UIDragDetector", {
            [React.Tag] = if arg1.testId == nil then nil else `data-testid={arg1.testId}-drag-detector`,
            BoundingUI = var3,
            DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
            [React.Event.DragContinue] = var2.onDragContinue,
            [React.Event.DragEnd] = var2.onDragEnd,
            [React.Event.DragStart] = var2.onDragStart
        })
    end

    if var4 ~= nil and arg1.dragInputTarget ~= nil then
        var4 = ReactRoblox.createPortal({ DragDetector = var4 }, arg1.dragInputTarget)
    end

    local createElement = React.createElement
    local str1 = "ScreenGui"
    local tbl2 = {
        [React.Tag] = if arg1.testId == nil then nil else `data-testid={arg1.testId}-screen`,
        DisplayOrder = arg1.displayOrder or 0,
        Name = "FloatingWindow",
        ref = var3,
        ResetOnSpawn = false,
        ScreenInsets = arg1.screenInsets or Enum.ScreenInsets.CoreUISafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local tbl3 = { Bounds = 0 }
    local createElement2 = React.createElement
    local str2 = "Frame"
    local tbl4 = {
        [React.Change.AbsoluteSize] = var2.refit,
        [React.Tag] = if arg1.testId == nil then nil else `data-testid={arg1.testId}-bounds`,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(var1.left, var1.top),
        ref = var2.boundsRef,
        Size = UDim2.new(1, -(var1.left + var1.right), 1, -(var1.top + var1.bottom))
    }
    local tbl5 = {
        Window = React.createElement("Frame", {
            [React.Change.AbsoluteSize] = var2.refit,
            [React.Tag] = if arg1.testId == nil then nil else `data-testid={arg1.testId}`,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = var2.position,
            ref = var2.windowRef,
            Size = arg1.size,
            Visible = var2.initialized
        }, {
            DragDetector = var4,
            Content = arg1.children
        })
    }
    tbl3.Bounds = createElement2(str2, tbl4, tbl5)
    return createElement(str1, tbl2, tbl3)
end

return Window
