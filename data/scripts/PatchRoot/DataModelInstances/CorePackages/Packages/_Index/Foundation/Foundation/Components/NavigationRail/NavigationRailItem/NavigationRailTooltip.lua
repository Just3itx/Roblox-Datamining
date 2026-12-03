-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local Constants = require(Foundation.Constants)
local Popover = require(Foundation.Components.Popover)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function NavigationRailTooltipPanel(tbl1)
    local var1 = useTokens()
    local var2, var3 = React.useState(false)

    React.useEffect(function()
        var3(tbl1.isHovered and tbl1.noLabel)
    end, { tbl1.isHovered, tbl1.noLabel })

    local x = useScaledValue(Constants.TOOLTIP_MAX_WIDTH)
    local side = React.useMemo(function()
        return {
            position = PopoverSide.Right,
            offset = var1.Size.Size_200
        }
    end, { var1 })

    return React.createElement(Popover.Root, {
        isOpen = var2 and tbl1.noLabel,
        testId = tbl1.testId
    }, {
        Anchor = React.createElement(Popover.Anchor, { anchorRef = tbl1.anchorRef }),
        Content = React.createElement(
            Popover.Content,
            {
                side = side,
                radius = Radius.Small,
                backgroundStyle = var1.Inverse.Surface.Surface_0,
                selectionGroup = false
            },
            React.createElement(View, {
                tag = "col gap-xsmall auto-xy",
                padding = {
                    top = UDim.new(0, var1.Size.Size_100),
                    bottom = UDim.new(0, var1.Size.Size_150),
                    left = UDim.new(0, var1.Size.Size_150),
                    right = UDim.new(0, var1.Size.Size_150)
                },
                sizeConstraint = {
                    MaxSize = Vector2.new(x, math.huge)
                }
            }, {
                Title = React.createElement(Text, {
                    LayoutOrder = 1,
                    Text = tbl1.title,
                    tag = "shrink auto-xy text-body-small text-truncate-end content-inverse-emphasis",
                    testId = `{tbl1.testId}--title`
                })
            })
        )
    })
end

local function NavigationRailTooltip(tbl1)
    local _, var1 = usePlugin()

    if isPluginSecurity() and var1 then
        return nil
    end

    return React.createElement(NavigationRailTooltipPanel, tbl1)
end

return NavigationRailTooltip
