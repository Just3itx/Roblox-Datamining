-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local ControlState = require(Foundation.Enums.ControlState)
local IconSize = require(Foundation.Enums.IconSize)
local MorphingRow = require(script.Parent.MorphingRow)
local _MorphingRowIndicator = require(script.Parent.MorphingRowIndicator)
local NavigationRailItemContext = require(script.Parent.NavigationRailItemContext)
local NavigationRailItemIcon = require(script.Parent.NavigationRailItemIcon)
local NavigationRailTooltip = require(script.Parent.NavigationRailTooltip)
local SectionHeader = require(script.Parent.SectionHeader)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getIndicatorRing = require(script.Parent.getIndicatorRing)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local tbl1 = {
    collapsedLabels = false,
    hasDivider = false,
    isActive = false,
    isCollapsed = false,
    testId = "--foundation-navigation-rail-item"
}

return React.memo(React.forwardRef(function(arg1, arg2) -- name: NavigationRailTab
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()
    local var3 = React.useContext(NavigationRailItemContext)
    local var4, onStateChanged = React.useState(ControlState.Default)
    local var6 = React.useRef(nil)
    React.useImperativeHandle(arg2, function()
        return var6.current
    end, {})

    local isHeld = not (var3.heldWidth == nil) and not var1.isCollapsed

    local var7 = React.useMemo(function()
        local var7 = if var1.isCollapsed then var2.Size.Size_1800 else var2.Size.Size_100 * 64
        return React.createBinding(var7)
    end, { var1.isCollapsed, var2 })
    local var8 = React.useMemo(function()
        return React.createBinding(if var1.isCollapsed then 1 else 0)
    end, { var1.isCollapsed })
    local railWidth = var3.railWidth or var7
    local collapseProgress = var3.collapseProgress or var8

    local bool2 = var1.onActivated ~= nil or var1.onRailActivated ~= nil
    local var11 = React.useCallback(function()
        local onActivated = var1.onActivated
        if onActivated ~= nil then
            onActivated()
            return
        end
        local onRailActivated = var1.onRailActivated
        local id = var1.id
        if onRailActivated ~= nil and id ~= nil then
            onRailActivated(id)
        end
    end, { var1.onActivated, var1.onRailActivated, var1.id })

    local value = var1.indicator and var1.indicator.value
    local icon = React.createElement(NavigationRailItemIcon, {
        icon = if var1.isActive and var1.selectedIcon then var1.selectedIcon else var1.icon,
        isActive = var1.isActive,
        size = IconSize.Medium,
        style = if var1.isActive then var2.Color.Content.Emphasis else var2.Color.Content.Default,
        testId = `{var1.testId}--icon`
    })
    local var12 = getIndicatorRing

    local var13 = var3.backgroundStyle or var2.Color.Common.NavigationBar

    local collapsedLabels = var1.collapsedLabels
    local isActive = var1.isActive
    local var14 = if bool2 then var4 else ControlState.Default
    local indicatorMask, indicatorPlate = var12(var2, var13, value, collapsedLabels, isActive, var14)

    local createElement = React.createElement
    local var17 = View
    local var18 = withCommonProps(var1, { tag = "col size-full-0 auto-y" })

    local tbl2 = {
        SectionHeader = React.createElement(SectionHeader, {
            hasDivider = var1.hasDivider,
            sectionTitle = var1.sectionTitle,
            isCompact = var1.isCollapsed,
            isTargetCollapsed = var3.isTargetCollapsed,
            testId = var1.testId,
            isHeld = isHeld,
            heldWidth = var3.heldWidth,
            hasSectionPadding = true,
            isResizing = var3.isResizing,
            collapseProgress = collapseProgress,
            railWidth = railWidth
        }),
        Row = 0,
        Tooltip = 0
    }
    local createElement2 = React.createElement
    local var19 = MorphingRow
    local tbl3 = {
        railWidth = railWidth,
        collapseProgress = collapseProgress,
        showCaption = var1.collapsedLabels,
        showSideLabel = var1.collapsedLabels or not var1.isCollapsed,
        rowRef = var6,
        text = var1.text,
        icon = icon,
        indicator = var1.indicator,
        indicatorMask = indicatorMask,
        indicatorPlate = indicatorPlate,
        onStateChanged = onStateChanged,
        isActive = var1.isActive,
        isResizing = var3.isResizing,
        onActivated = 0,
        testId = 0
    }

    if not bool2 then
        var11 = nil
    end

    tbl3.onActivated = var11
    tbl3.testId = var1.testId
    tbl2.Row = createElement2(var19, tbl3)

    tbl2.Tooltip = React.createElement(NavigationRailTooltip, {
        title = var1.tooltipText or var1.text,
        anchorRef = var6,
        noLabel = var1.isCollapsed and not var1.collapsedLabels,
        isHovered = var4 == ControlState.Hover,
        testId = `{var1.testId}--tooltip`
    })
    return createElement(var17, var18, tbl2)
end))
