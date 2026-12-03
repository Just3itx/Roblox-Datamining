-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local _BuilderIcons = require(FoundationParent.BuilderIcons)
local React = require(FoundationParent.React)

local Constants = require(Foundation.Constants)
local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

local _DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)

local _getDataSliderAccessoryForm = require(script.Parent.getDataSliderAccessoryForm)

local useDataSliderAccessoryVariants = require(script.Parent.useDataSliderAccessoryVariants)

local function DataSliderAccessory(tbl1)
    local var1 = useTokens()
    local var2 = useDataSliderAccessoryVariants(var1, tbl1.placement, tbl1.position)
    local icon = if tbl1.form == "Icon" or tbl1.text == nil then tbl1.icon else nil
    return React.createElement(View, {
        tag = var2.container.tag,
        GroupTransparency = if tbl1.isDisabled then Constants.DISABLED_TRANSPARENCY else nil,
        LayoutOrder = tbl1.LayoutOrder,
        testId = tbl1.testId
    }, {
        Icon = if icon then React.createElement(
            Icon,
            {
                name = icon,
                variant = tbl1.iconVariant,
                LayoutOrder = 1,
                testId = `{tbl1.testId}--icon`
            }
        ) else nil,
        Text = if icon == nil and tbl1.text then React.createElement(
            Text,
            {
                Text = tbl1.text,
                tag = var2.text.tag,
                LayoutOrder = 2,
                testId = `{tbl1.testId}--text`
            }
        ) else nil
    })
end

return DataSliderAccessory
