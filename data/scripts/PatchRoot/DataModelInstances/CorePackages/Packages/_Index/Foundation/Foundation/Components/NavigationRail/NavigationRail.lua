-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)
local ReactOtter = require(FoundationParent.ReactOtter)

local Divider = require(Foundation.Components.Divider)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local NavigationRailItem = require(script.Parent.NavigationRailItem)
local Orientation = require(Foundation.Enums.Orientation)
local ScrollView = require(Foundation.Components.ScrollView)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local Visibility = require(Foundation.Enums.Visibility)
local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local tbl1 = {
    collapsedLabels = false,
    isCollapsed = false,
    stickyFooter = false,
    stickyHeader = false,
    testId = "--foundation-navigation-rail"
}

local function renderItems(tbl2)
    local result = ({})

    for layoutOrder, item in tbl2.items do
        local str1 = tostring(item.id)
        result[str1] = React.createElement(NavigationRailItem, {
            text = item.text,
            icon = item.icon,
            selectedIcon = item.selectedIcon,
            indicator = item.indicator,
            hasDivider = item.hasDivider,
            sectionTitle = item.sectionTitle,
            isActive = item.id == tbl2.activeItemId,
            isCollapsed = tbl2.isCollapsed,
            collapsedLabels = tbl2.collapsedLabels,
            id = item.id,
            onActivated = item.onActivated,
            onRailActivated = tbl2.onActivated,
            LayoutOrder = layoutOrder,
            testId = item.testId or `{tbl2.testId}--item-{item.id}`
        })
    end

    return result
end

return React.memo(React.forwardRef(function(arg1, ref) -- name: NavigationRail
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()
    local var3 = usePreferences()
    local var4 = useNavigationRailVariants(var2, var1.isCollapsed)

    local navigationBar = var2.Color.Common.NavigationBar
    local width = var4.container.width
    local widths = var4.widths

    local isResizing, var6 = React.useState(false)

    local var7 = React.useCallback(function()
        var6(false)
    end, {})

    local railWidth, var9 = ReactOtter.useAnimatedBinding(width, var7)

    local var10 = React.useRef(width)
    if var10.current ~= width then
        var10.current = width
        var6(true)
    end

    React.useEffect(function()
        if var3.reducedMotion then
            var9((ReactOtter.instant(width)))
            var6(false)
            return
        end
        var9(ReactOtter.ease(width, { easingStyle = var2.Ease.StandardOut, duration = var2.Time.Time_200 }))
    end, {
        width,
        var3.reducedMotion,
        var2.Ease.StandardOut,
        var2.Time.Time_200
    })

    local isCollapsed = var1.isCollapsed and not isResizing

    local collapseProgress = React.useMemo(function()
        return railWidth:map(function(num1: number): number
            return 1 - math.clamp((num1 - widths.collapsed) / (widths.expanded - widths.collapsed), 0, 1)
        end)
    end, { railWidth, widths })

    local var13 = React.useMemo(function()
        return railWidth:map(function(xOffset: number): UDim2
            return UDim2.new(0, xOffset, 1, 0)
        end)
    end, { railWidth })

    local value = React.useMemo(function()
        return {
            backgroundStyle = navigationBar,
            collapseProgress = collapseProgress,
            heldWidth = if isResizing and not var1.collapsedLabels then var4.items.heldWidth else nil,
            isResizing = isResizing,
            isTargetCollapsed = var1.isCollapsed,
            railWidth = railWidth
        }
    end, {
        navigationBar,
        collapseProgress,
        isResizing,
        var1.collapsedLabels,
        var4.items.heldWidth,
        var1.isCollapsed,
        railWidth
    })

    local var15, var16 = React.useBinding(0)

    local onAbsoluteWindowSizeChanged = React.useCallback(function(arg2)
        var16(arg2.AbsoluteWindowSize.Y)
    end, {})

    local var18 = React.useMemo(function()
        return var15:map(function(yOffset: number): UDim2
            return UDim2.new(1, 0, 0, yOffset)
        end)
    end, { var15 })

    local tag = if var1.collapsedLabels then var4.labeledList.tag else var4.items.tag
    local footerItems = var1.footerItems
    local element

    if footerItems == nil or not (#footerItems > 0) then
        element = nil
    else
        element = React.createElement(
            View,
            {
                tag = if var1.collapsedLabels then var4.labeledList.tag else var4.footerItems.tag,
                LayoutOrder = 2,
                testId = `{var1.testId}--footer-items`
            },
            (renderItems({
                items = footerItems,
                activeItemId = var1.activeItemId,
                isCollapsed = isCollapsed,
                collapsedLabels = var1.collapsedLabels,
                onActivated = var1.onActivated,
                testId = var1.testId
            }))
        )
    end

    local element2 = if var1.header == nil then nil else React.createElement(
        View,
        {
            tag = var4.header.tag,
            LayoutOrder = 1,
            testId = `{var1.testId}--header`
        },
        var1.header
    )
    local items = React.createElement(
        View,
        {
            tag = tag,
            LayoutOrder = 2,
            testId = `{var1.testId}--items`
        },
        (renderItems({
            items = var1.items,
            activeItemId = var1.activeItemId,
            isCollapsed = isCollapsed,
            collapsedLabels = var1.collapsedLabels,
            onActivated = var1.onActivated,
            testId = var1.testId
        }))
    )
    local element4

    if var1.footer == nil and element == nil then
        element4 = nil
    else
        element4 = React.createElement(
            View,
            {
                tag = var4.block.tag,
                LayoutOrder = 3,
                testId = `{var1.testId}--footer-block`
            },
            {
                Footer = if var1.footer == nil then nil else React.createElement(
                    View,
                    {
                        tag = var4.footerItems.tag,
                        LayoutOrder = 1,
                        testId = `{var1.testId}--footer`
                    },
                    var1.footer
                ),
                FooterItems = element
            }
        )
    end
    local createElement = React.createElement
    local var19 = View
    local var20 = withCommonProps(
        var1,
        {
            tag = var4.container.tag,
            backgroundStyle = navigationBar,
            Size = var13,
            selectionGroup = true,
            ref = ref
        }
    )
    local tbl2 = { Content = 0, Edge = 0 }
    local createElement2 = React.createElement
    local provider = NavigationRailItemContext.Provider
    local tbl3 = { value = value }
    local tbl4 = { Content = 0 }
    local createElement3 = React.createElement
    local var21 = View
    local tbl5 = {
        tag = var4.content.tag
    }
    local tbl6 = {
        Header = if var1.stickyHeader then element2 else nil,
        Body = 0,
        Footer = 0
    }
    local createElement4 = React.createElement
    local var22 = ScrollView
    local tbl7 = {
        tag = var4.body.tag,
        LayoutOrder = 2,
        selection = { Selectable = false },
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = if var1.isCollapsed then Visibility.None else nil
        },
        onAbsoluteWindowSizeChanged = onAbsoluteWindowSizeChanged,
        testId = `{var1.testId}--body`
    }
    local tbl8 = { Column = 0 }
    local createElement5 = React.createElement
    local var23 = View
    local tbl9 = {
        tag = var4.column.tag,
        Size = var18,
        testId = `{var1.testId}--column`
    }
    local tbl10 = { Top = 0, Bottom = 0 }
    local createElement6 = React.createElement
    local var24 = View
    local tbl11 = {
        tag = var4.block.tag,
        LayoutOrder = 1
    }
    local tbl12 = { Header = 0, Items = 0 }
    if var1.stickyHeader then
        element2 = nil
    end

    tbl12.Header = element2
    tbl12.Items = items
    tbl10.Top = createElement6(var24, tbl11, tbl12)

    tbl10.Bottom = if var1.stickyFooter then nil else element4
    tbl8.Column = createElement5(var23, tbl9, tbl10)
    tbl6.Body = createElement4(var22, tbl7, tbl8)

    if not var1.stickyFooter then
        element4 = nil
    end

    tbl6.Footer = element4
    tbl4.Content = createElement3(var21, tbl5, tbl6)
    tbl2.Content = createElement2(provider, tbl3, tbl4)

    tbl2.Edge = React.createElement(Divider, {
        orientation = Orientation.Vertical,
        AnchorPoint = var4.edge.AnchorPoint,
        Position = var4.edge.Position,
        testId = `{var1.testId}--edge`
    })
    return createElement(var19, var20, tbl2)
end))
