-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local Dash = require(FoundationParent.Dash)
local React = require(FoundationParent.React)

local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local Divider = require(Foundation.Components.Divider)
local NavigationBarActiveIndicator = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTab = require(script.Parent.NavigationBarTab)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local width = BreakpointConfig.widths[Breakpoint.Small]

local tbl1 = { isDocked = true, hasLabels = true, testId = "--foundation-navigation-bar" }

return React.memo(React.forwardRef(function(arg1, ref) -- name: NavigationBar
    local var1 = withDefaults(arg1, tbl1)

    local var2, var3 = React.useState(var1.defaultActiveItemId or Dash.get(var1.items, { 1, "id" }))
    if var1.activeItemId ~= nil then
        var2 = var1.activeItemId
    end
    local onActivated = React.useCallback(function(arg2)
        var3(arg2)
        if var1.onActivated then
            var1.onActivated(arg2)
        end
    end, { var1.onActivated })

    local var5 = useTokens()
    local isCapsule = not var1.isDocked
    local var6 = React.useRef(nil)
    local var4 = React.useRef(nil)
    local var8 = React.useRef({})
    local tabRefs = React.useMemo(function()
        local current = var8.current
        for _, item in var1.items do
            if not current[item.id] then
                current[item.id] = React.createRef()
            end
        end
        return current
    end, { var1.items })

    local isVisible = Dash.some(var1.items, function(arg2): boolean
        return arg2.id == var2
    end)

    local containerRef = if isCapsule then var4 else ref or var6
    local activeIndicator = React.createElement(NavigationBarActiveIndicator, {
        activeItemId = var2,
        isVisible = isVisible,
        isCapsule = isCapsule,
        containerRef = containerRef,
        tabRefs = tabRefs,
        items = var1.items,
        hasLabels = var1.hasLabels,
        testId = `{var1.testId}--active-indicator`
    })

    local var12 = Dash.map(var1.items, function(arg2, layoutOrder)
        return React.createElement(NavigationBarTab, {
            key = tostring(arg2.id),
            item = arg2,
            isActive = arg2.id == var2,
            hasLabel = var1.hasLabels,
            isCapsule = isCapsule,
            onActivated = onActivated,
            LayoutOrder = layoutOrder,
            ref = tabRefs[arg2.id],
            testId = `{var1.testId}--item-{arg2.id}`
        })
    end)

    if not isCapsule then
        return React.createElement(
            View,
            withCommonProps(var1, {
                tag = "size-full-0 auto-y",
                backgroundStyle = var5.Color.Common.NavigationBar,
                onActivated = Dash.noop,
                stateLayer = {
                    affordance = StateLayerAffordance.None
                },
                selection = { Selectable = false },
                ref = ref or var6
            }),
            {
                ActiveIndicator = activeIndicator,
                Divider = React.createElement(Divider, { testId = `{var1.testId}--divider` }),
                Tabs = React.createElement(View, {
                    tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
                    sizeConstraint = {
                        MaxSize = Vector2.new(width, math.huge)
                    },
                    ZIndex = 2,
                    testId = `{var1.testId}--tabs`
                }, var12)
            }
        )
    end

    return React.createElement(View, withCommonProps(var1, { tag = "size-full-0 auto-y margin-x-small", ref = ref }), {
        Capsule = React.createElement(View, {
            tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
            sizeConstraint = {
                MaxSize = Vector2.new(width, math.huge)
            },
            onActivated = Dash.noop,
            stateLayer = {
                affordance = StateLayerAffordance.None
            },
            selection = { Selectable = false },
            testId = `{var1.testId}--capsule`
        }, {
            ActiveIndicator = activeIndicator,
            Tabs = React.createElement(View, {
                tag = "size-full-0 auto-y",
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, var5.Size.Size_150),
                    SortOrder = Enum.SortOrder.LayoutOrder
                },
                ref = var4,
                ZIndex = 2,
                testId = `{var1.testId}--tabs`
            }, var12)
        })
    })
end))
