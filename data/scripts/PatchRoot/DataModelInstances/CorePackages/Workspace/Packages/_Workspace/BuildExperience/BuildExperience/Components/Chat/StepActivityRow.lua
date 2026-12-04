-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)

local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local escapeRichText = require(BuildExperience.utils.escapeRichText)

local Icon = Foundation.Icon
local Progress = Foundation.Progress
local FoundationText = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function colorToHex(muted): string -- Luacid: Inlined by compiler; 1 call site recovered
    return `#{muted.Color3:ToHex()}`
end

local function StepActivityRow(tbl1)
    local var1 = Foundation.Hooks.useTokens()
    local groupTransparency = React.useBinding(0)
    local size500 = var1.Size.Size_500
    local body = tbl1.body
    local bool1 = body ~= nil
    local bool2 = tbl1.isExpanded == true
    local onToggle = tbl1.onToggle
    local ref = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useRef(nil) else nil
    local var4 = if FFlagBuildExperienceChatAccordionScrollAnchor then React.useContext(ChatScrollAnchorContext) else nil
    local var5 = if FFlagBuildExperienceTurnWorkTelemetry then React.useContext(TurnWorkTelemetryContext) else nil
    local index = tbl1.index
    local onActivated = React.useCallback(function()
        if FFlagBuildExperienceChatAccordionScrollAnchor and var4 ~= nil and ref ~= nil then
            var4(ref.current)
        end
        if var5 ~= nil then
            var5.recordStepToggle(index, not bool2)
        end
        if onToggle ~= nil then
            onToggle()
        end
    end, FFlagBuildExperienceTurnWorkTelemetry and {
        var4,
        onToggle,
        var5,
        index,
        bool2
    } or { var4, onToggle })

    local var7, var8 = string.match(tbl1.title, "^(%S+)%s+(.*)$")
    local str1 = `<b>{escapeRichText(var7 or tbl1.title)}</b>`
    if var8 ~= nil and var8 ~= "" then
        str1 ..= ` <font color="{colorToHex(var1.Color.Content.Muted)}">{escapeRichText(var8)}</font>`
    end

    local createElement = React.createElement
    local var9 = View
    local tbl2 = {
        LayoutOrder = tbl1.LayoutOrder,
        tag = "col size-full-0 auto-y"
    }
    local tbl3 = { Step = 0, Body = 0, Connector = 0 }
    local createElement2 = React.createElement
    local var10 = View
    local tbl4 = {
        LayoutOrder = 1,
        ref = ref,
        onActivated = if bool1 then onActivated else nil,
        stateLayer = {
            affordance = StateLayerAffordance.None
        },
        tag = "row align-y-top gap-small size-full-0 auto-y",
        testId = "StepActivityRow.Summary"
    }

    local tbl5 = { Marker = 0, Title = 0, Chevron = 0 }
    local createElement3 = React.createElement
    local var11 = View
    local tbl6 = {
        LayoutOrder = 1,
        Size = UDim2.fromOffset(size500, size500),
        tag = "align-x-center align-y-center"
    }
    local tbl7 = {
        Number = if tbl1.isRunning == true then nil else React.createElement(
            FoundationText,
            {
                Text = tostring(tbl1.index),
                testId = "StepActivityRow.Number",
                tag = "auto-xy text-body-small content-default"
            }
        ),
        Spinner = if tbl1.isRunning == true then React.createElement(
            View,
            { GroupTransparency = groupTransparency, tag = "auto-xy clip" },
            {
                Progress = React.createElement(
                    Progress,
                    {
                        shape = ProgressShape.Circle,
                        size = ProgressSize.Small,
                        testId = "StepActivityRow.Spinner"
                    }
                )
            }
        ) else nil
    }
    tbl5.Marker = createElement3(var11, tbl6, tbl7)

    tbl5.Title = React.createElement(FoundationText, {
        LayoutOrder = 2,
        RichText = true,
        Text = str1,
        testId = "StepActivityRow.Title",
        tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
    })
    local var12

    if bool1 then
        local createElement4 = React.createElement
        local var13 = View
        local tbl8 = {
            LayoutOrder = 3,
            Size = UDim2.fromOffset(var1.Size.Size_300, size500)
        }
        local tbl9 = {
            Icon = React.createElement(Icon, {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                name = if bool2 then IconName.ChevronSmallUp else IconName.ChevronSmallDown,
                size = IconSize.XSmall,
                style = var1.Color.Content.Muted,
                testId = "StepActivityRow.Chevron"
            }),
            HitArea = React.createElement(View, {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(var1.Size.Size_1000, var1.Size.Size_800),
                onActivated = onActivated,
                selection = { Selectable = false },
                stateLayer = {
                    affordance = StateLayerAffordance.None
                },
                testId = "StepActivityRow.ChevronHitArea"
            })
        }
        var12 = createElement4(var13, tbl8, tbl9)
    else
        var12 = nil
    end

    tbl5.Chevron = var12
    tbl3.Step = createElement2(var10, tbl4, tbl5)
    local var13

    if bool2 and body ~= nil then
        local createElement4 = React.createElement
        local var14 = View
        local tbl8 = { LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y padding-y-xxsmall" }

        local tbl9 = {
            Gutter = React.createElement(View, { LayoutOrder = 1, Size = UDim2.fromOffset(size500, 0) }),
            Text = React.createElement(FoundationText, {
                LayoutOrder = 2,
                Text = body,
                testId = "StepActivityRow.Body",
                tag = "fill auto-y text-body-small text-wrap text-align-x-left content-muted"
            }, {
                Rail = if tbl1.isLast == true then nil else React.createElement(View, {
                    Position = UDim2.fromOffset(-(var1.Gap.Small + size500 / 2), 0),
                    Size = UDim2.new(0, 1, 1, 0),
                    testId = "StepActivityRow.Rail",
                    tag = "bg-shift-200"
                })
            })
        }
        var13 = createElement4(var14, tbl8, tbl9)
    else
        var13 = nil
    end

    tbl3.Body = var13
    local element2

    if tbl1.isLast == true then
        element2 = nil
    else
        element2 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                Size = UDim2.fromOffset(size500, var1.Size.Size_250),
                tag = "align-x-center align-y-center"
            },
            {
                Line = React.createElement(
                    View,
                    {
                        Size = UDim2.fromOffset(1, var1.Size.Size_150),
                        testId = "StepActivityRow.Connector",
                        tag = "bg-shift-200"
                    }
                )
            }
        )
    end

    tbl3.Connector = element2
    return createElement(var9, tbl2, tbl3)
end

return StepActivityRow
