-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:51:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceUIKitParent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(AvatarExperienceUIKitParent.React)
local Foundation = require(AvatarExperienceUIKitParent.Foundation)
local FoundationText = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset

local FFlagAXAddTextXAlignmentProp = require(AvatarExperienceUIKitParent.AvatarExperienceFlags).FFlagAXAddTextXAlignmentProp
local FFlagAXItemCardComponentsMemo = require(AvatarExperienceUIKitParent.AvatarExperienceFlags).FFlagAXItemCardComponentsMemo
local FFlagAXItemCardTitleMaxLines = require(AvatarExperienceUIKitParent.AvatarExperienceFlags).FFlagAXItemCardTitleMaxLines

local function ItemCardTitle(tbl1)
    local var1 = useTokens()

    local element = nil
    local var2, maxLines

    if FFlagAXItemCardTitleMaxLines then
        local var3 = useTextSizeOffset()
        if tbl1.titleTextSize then
            var2 = tbl1.titleTextSize
        else
            var2 = var1.Typography.TitleMedium
        end
        maxLines = tbl1.maxLines
        if maxLines then
            local var4 = ((var2.FontSize or 0) + var3) * (var2.LineHeight or 1)
            element = React.createElement("UISizeConstraint", { MaxSize = Vector2.new(math.huge, math.ceil(var4 * maxLines)) })
        end
    else
        var2 = nil
        maxLines = nil
    end

    local var3 = FFlagAXItemCardTitleMaxLines and { MaxLines = element } or nil

    local createElement = React.createElement
    local var4 = FoundationText
    local tbl2 = {
        textStyle = var1.Color.Content.Emphasis,
        fontStyle = 0,
        LayoutOrder = 0,
        Text = 0,
        TextXAlignment = 0,
        Size = 0,
        AutomaticSize = 0,
        TextWrapped = 0,
        TextTruncate = 0
    }

    if not (FFlagAXItemCardTitleMaxLines and tbl1.maxLines) then
        if tbl1.titleTextSize then
            var2 = tbl1.titleTextSize
        else
            var2 = var1.Typography.TitleMedium
        end
    end

    tbl2.fontStyle = var2

    tbl2.LayoutOrder = tbl1.LayoutOrder
    tbl2.Text = tbl1.title
    tbl2.TextXAlignment = if FFlagAXAddTextXAlignmentProp and tbl1.TextXAlignment then tbl1.TextXAlignment else Enum.TextXAlignment.Left

    tbl2.Size = UDim2.fromScale(1, 0)
    tbl2.AutomaticSize = Enum.AutomaticSize.Y
    tbl2.TextWrapped = if maxLines then true else nil
    tbl2.TextTruncate = Enum.TextTruncate.SplitWord
    return createElement(var4, tbl2, var3)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardTitle))
end

return ItemCardTitle
