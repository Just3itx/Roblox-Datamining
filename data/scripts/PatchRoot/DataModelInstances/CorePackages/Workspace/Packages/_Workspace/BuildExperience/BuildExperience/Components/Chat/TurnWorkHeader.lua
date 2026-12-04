-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local Icon = Foundation.Icon
local FoundationText = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function TurnWorkHeader(tbl1)
    local var1 = Foundation.Hooks.useTokens()

    local createElement = React.createElement
    local var2 = View
    local tbl2 = {
        LayoutOrder = tbl1.LayoutOrder,
        ref = tbl1.summaryRef,
        onActivated = tbl1.onActivated,
        stateLayer = {
            affordance = StateLayerAffordance.None
        },
        tag = "row align-y-top gap-xsmall size-full-0 auto-y padding-y-xxsmall",
        testId = "ChatTurnBlock.TurnWork.Header"
    }

    local tbl3 = { Marker = 0, Label = 0 }

    local createElement2 = React.createElement
    local var3 = View
    local tbl4 = {
        LayoutOrder = 1,
        Size = UDim2.fromOffset(var1.Size.Size_500, var1.Size.Size_500),
        tag = "align-x-center align-y-center"
    }
    local tbl5 = {
        Chevron = React.createElement(Icon, {
            name = if tbl1.isExpanded then IconName.ChevronLargeDown else IconName.ChevronLargeRight,
            size = IconSize.XSmall,
            style = var1.Color.Content.Muted,
            testId = "ChatTurnBlock.TurnWork.Header.Chevron"
        })
    }
    tbl3.Marker = createElement2(var3, tbl4, tbl5)

    tbl3.Label = React.createElement(FoundationText, {
        LayoutOrder = 2,
        Text = tbl1.text,
        tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-muted",
        testId = "ChatTurnBlock.TurnWork.Header.Label"
    })
    return createElement(var2, tbl2, tbl3)
end

return TurnWorkHeader
