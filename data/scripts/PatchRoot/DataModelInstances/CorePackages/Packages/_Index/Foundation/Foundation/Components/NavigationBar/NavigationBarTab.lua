-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local BuilderIcons = require(FoundationParent.BuilderIcons)
local React = require(FoundationParent.React)

local AvatarIcon = require(Foundation.Components.AvatarIcon)
local AvatarIconSize = require(Foundation.Enums.AvatarIconSize)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicator = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local Text = require(Foundation.Components.Text)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(React.forwardRef(function(tbl1, ref) -- name: NavigationBarTab
    local var1 = useTokens()
    local item = tbl1.item

    local element = nil
    if typeof(item.icon) == "table" and item.icon.type == "Avatar" then
        element = React.createElement(View, {
            tag = {
                ["auto-xy radius-circle"] = true,
                ["stroke-thick stroke-system-contrast"] = tbl1.isActive,
                ["stroke-standard stroke-emphasis"] = not tbl1.isActive
            },
            testId = `{tbl1.testId}--avatar-ring`
        }, {
            Avatar = React.createElement(
                AvatarIcon,
                {
                    userId = item.icon.userId,
                    size = AvatarIconSize.Large,
                    testId = `{tbl1.testId}--avatar`
                }
            )
        })
    elseif typeof(item.icon) == "string" then
        element = React.createElement(Icon, {
            name = item.icon,
            variant = if tbl1.isActive then BuilderIcons.IconVariant.Filled else BuilderIcons.IconVariant.Regular,
            size = IconSize.Large,
            style = var1.Color.Content.Emphasis,
            testId = `{tbl1.testId}--icon`
        })
    end

    local createElement = React.createElement
    local var2 = View

    local tbl2 = {
        LayoutOrder = tbl1.LayoutOrder,
        tag = "fill auto-y",
        onActivated = function()
            tbl1.onActivated(item.id)
        end,
        stateLayer = {
            affordance = StateLayerAffordance.None
        },
        ref = ref,
        testId = tbl1.testId
    }

    local tbl3 = { Content = 0 }
    local createElement2 = React.createElement
    local var3 = View
    local tbl4 = {
        tag = {
            ["col align-x-center"] = true,
            ["gap-xxsmall size-full-0 auto-y"] = not tbl1.isCapsule,
            ["align-y-center"] = tbl1.isCapsule,
            ["gap-xsmall size-full-1400"] = tbl1.isCapsule and tbl1.hasLabel,
            ["size-full-1200"] = tbl1.isCapsule and not tbl1.hasLabel
        },
        padding = not tbl1.isCapsule
            and {
                top = UDim.new(0, var1.Padding.XXSmall + var1.Padding.Small),
                bottom = UDim.new(0, var1.Padding.XXSmall + var1.Padding.Small)
            }
            or nil,
        testId = `{tbl1.testId}--content`
    }
    local tbl5 = { Media = 0, Label = 0 }
    local createElement3 = React.createElement
    local var4 = View
    local tbl6 = { LayoutOrder = 1, tag = "size-600" }

    local tbl7 = { Icon = element, Status = 0 }
    local var5

    if item.indicator then
        local createElement4 = React.createElement
        local var6 = StatusIndicator
        local tbl8

        if item.indicator.value ~= nil then
            tbl8 = {
                value = item.indicator.value,
                max = item.indicator.max or 99,
                variant = StatusIndicatorVariant.Emphasis,
                size = StatusIndicatorSize.Small,
                mask = if tbl1.isCapsule then nil else var1.Color.Common.NavigationBar,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = if tbl1.isCapsule then UDim2.new(1, -var1.Size.Size_100, 0, 0) else UDim2.new(1, -var1.Size.Size_150, 0, var1.Size.Size_50),
                ZIndex = 2,
                testId = `{tbl1.testId}--status`
            }
        else
            tbl8 = {
                variant = StatusIndicatorVariant.Emphasis,
                size = StatusIndicatorSize.Small,
                mask = if tbl1.isCapsule then nil else var1.Color.Common.NavigationBar,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = if tbl1.isCapsule then UDim2.fromScale(1, 0) else UDim2.new(1, -var1.Size.Size_50, 0, var1.Size.Size_50),
                ZIndex = 2,
                testId = `{tbl1.testId}--status`
            }
        end

        var5 = createElement4(var6, tbl8)
    else
        var5 = nil
    end

    tbl7.Status = var5
    tbl5.Media = createElement3(var4, tbl6, tbl7)

    tbl5.Label = if tbl1.hasLabel then React.createElement(Text, {
        LayoutOrder = 2,
        Text = item.text,
        tag = "size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end content-emphasis",
        testId = `{tbl1.testId}--label`
    }) else nil
    tbl3.Content = createElement2(var3, tbl4, tbl5)
    return createElement(var2, tbl2, tbl3)
end))
