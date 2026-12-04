-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:01:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SponsoredTilesParent = script:FindFirstAncestor("SponsoredTiles").Parent

local React = require(SponsoredTilesParent.React)
local Foundation = require(SponsoredTilesParent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function SponsoredFootnoteLabel(tbl1)
    local var1 = useTokens()
    local captionSmall = var1.Typography.CaptionSmall
    local size400 = var1.Size.Size_400
    local var2 = normalizeFontFace(captionSmall.Font)

    return React.createElement("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, size400),
        BackgroundTransparency = 1,
        LayoutOrder = tbl1.layoutOrder,
        Text = tbl1.text,
        TextSize = captionSmall.FontSize,
        LineHeight = size400 / captionSmall.FontSize,
        FontFace = Font.new(var2.Family, Enum.FontWeight.Regular, var2.Style),
        TextColor3 = tbl1.textColor or var1.DarkMode.Content.Muted.Color3,
        TextXAlignment = tbl1.textXAlignment or Enum.TextXAlignment.Left,
        TextWrapped = true,
        TextTruncate = Enum.TextTruncate.SplitWord
    }, {
        UISizeConstraint = React.createElement("UISizeConstraint", { MaxSize = Vector2.new(tbl1.maxWidth or math.huge, size400 * 2) })
    })
end

return SponsoredFootnoteLabel
