-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local _NavigationBarTab = require(script.Parent.NavigationBarTab)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function NavigationBarActiveIndicator(tbl1)
    local var1 = useTokens()

    local var2 = useAnimatedHighlight(tbl1.activeItemId, tbl1.containerRef, tbl1.tabRefs, tbl1.items, tbl1.hasLabels)

    if tbl1.isCapsule then
        return React.createElement(View, {
            tag = "radius-circle bg-shift-200",
            Size = React.joinBindings({ var2.highlightWidth, var2.activeItemHeight }):map(function(tbl2): UDim2
                return UDim2.fromOffset(tbl2[1] + 2 * var1.Size.Size_200, tbl2[2])
            end),
            Position = var2.highlightPosition:map(function(num1: number): UDim2
                return UDim2.fromOffset(num1 - var1.Size.Size_200, 0)
            end),
            Visible = tbl1.isVisible,
            testId = tbl1.testId
        })
    end

    return React.createElement(View, {
        tag = "radius-circle bg-system-contrast",
        Size = var2.highlightWidth:map(function(xOffset: number): UDim2
            return UDim2.fromOffset(xOffset, var1.Size.Size_50)
        end),
        Position = var2.highlightPosition:map(function(xOffset: number): UDim2
            return UDim2.fromOffset(xOffset, 0)
        end),
        Visible = tbl1.isVisible,
        ZIndex = 3,
        testId = tbl1.testId
    })
end

return NavigationBarActiveIndicator
