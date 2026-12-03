-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)
local ReactRoblox = require(FoundationParent.ReactRoblox)

local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

local function useSizedStableContainer(automaticSize)
    local var1 = React.useMemo(function(): Frame
        local stableContent = Instance.new("Frame")
        stableContent.Name = "StableContent"
        stableContent.BackgroundTransparency = 1
        stableContent.BorderSizePixel = 0
        stableContent.AutomaticSize = automaticSize
        stableContent.Size = if automaticSize == Enum.AutomaticSize.Y then UDim2.fromScale(1, 0) else UDim2.fromOffset(0, 0)
        return stableContent
    end, { automaticSize })

    React.useEffect(function()
        return function()
            var1:Destroy()
        end
    end, { var1 })

    return var1, (React.useCallback(function(arg1)
        var1.Parent = arg1
    end, { var1 }))
end

local function SectionHeaderFade(tbl1)
    local var1, ref = useSizedStableContainer(tbl1.contentSize)

    local createElement = React.createElement
    local fragment = React.Fragment
    local var3 = nil
    local tbl2 = {
        Host = React.createElement(View, {
            AnchorPoint = tbl1.AnchorPoint,
            Position = tbl1.Position,
            Size = tbl1.Size,
            ZIndex = tbl1.ZIndex,
            padding = tbl1.padding,
            tag = tbl1.tag,
            backgroundStyle = tbl1.backgroundStyle,
            LayoutOrder = tbl1.LayoutOrder,
            testId = tbl1.testId,
            GroupTransparency = if tbl1.isFading then tbl1.transparency else nil,
            ref = ref
        }),
        Content = if tbl1.children == nil then nil else ReactRoblox.createPortal(tbl1.children, var1)
    }
    return createElement(fragment, var3, tbl2)
end

return SectionHeaderFade
