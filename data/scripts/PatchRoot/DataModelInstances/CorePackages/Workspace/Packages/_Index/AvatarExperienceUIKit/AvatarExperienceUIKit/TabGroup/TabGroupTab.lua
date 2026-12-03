-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:51:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local AvatarExperienceUIKitParent = AvatarExperienceUIKit.Parent
local React = require(AvatarExperienceUIKitParent.React)
local Foundation = require(AvatarExperienceUIKitParent.Foundation)
local useTokens = Foundation.Hooks.useTokens

local getFixedTabHeight = require(AvatarExperienceUIKit.Utils.getFixedTabHeight)

local AvatarExperienceFlags = require(AvatarExperienceUIKitParent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea

local FoundationText = Foundation.Text
local View = Foundation.View

local backgroundStyle = { Transparency = 1 }

local tbl2 = {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
}

local tbl1 = { Transparency = 1 }

local tbl4 = { offset = 0 }

return (React.forwardRef(function(tbl5, ref) -- name: TabGroupTabComponent
    local var1 = useTokens()
    local textStyle = if tbl5.isActive then tbl5.activeTextStyle or var1.Color.Content.Emphasis else tbl5.textStyle or var1.Color.Content.Muted
    local fontStyle = tbl5.fontStyle or var1.Typography.TitleLarge
    local var4 = tbl5.padding or Vector2.new(var1.Padding.Small, var1.Padding.Medium)

    local createElement = React.createElement
    local var5 = View
    local tbl6 = {
        ref = ref,
        onActivated = tbl5.onActivated,
        backgroundStyle = backgroundStyle,
        padding = 0,
        Size = 0,
        AutomaticSize = 0,
        layout = 0,
        cursor = 0,
        LayoutOrder = 0
    }

    if FFlagAXCategoryMenuVisualFixes then
        var4 = Vector2.new(var4.X, 0)
    end

    tbl6.padding = var4
    tbl6.Size = if FFlagAXCategoryMenuVisualFixes then UDim2.fromOffset(0, getFixedTabHeight(var1)) else UDim2.fromScale(0, 0)

    tbl6.AutomaticSize = if FFlagAXCategoryMenuVisualFixes then Enum.AutomaticSize.X else Enum.AutomaticSize.XY
    tbl6.layout = if FFlagAXCategoryMenuVisualFixes then tbl2 else nil
    tbl6.cursor = if FFlagAXCategoryMenuVisualFixes and FFlagAXCategoryTabFullRowTapArea then tbl4 else nil
    tbl6.LayoutOrder = tbl5.LayoutOrder
    return createElement(var5, tbl6, {
        Text = React.createElement(FoundationText, {
            Text = tbl5.text,
            textStyle = textStyle,
            fontStyle = fontStyle,
            Size = UDim2.fromScale(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            backgroundStyle = tbl1
        })
    })
end))
