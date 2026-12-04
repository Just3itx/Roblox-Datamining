-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshopParent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(AvatarWorkshopParent.React)
local Foundation = require(AvatarWorkshopParent.Foundation)
local useTokens = Foundation.Hooks.useTokens

local function ItemSlotCardBase(tbl1)
    local surface200 = useTokens().Color.Surface.Surface_200

    return React.createElement(
        Foundation.View,
        {
            tag = "col gap-xsmall size-1500-0 auto-y",
            LayoutOrder = tbl1.LayoutOrder
        },
        {
            Card = React.createElement(Foundation.View, {
                tag = {
                    ["size-1500-1500 stroke-default radius-medium"] = true,
                    ["stroke-contrast"] = tbl1.selected
                },
                LayoutOrder = 1,
                backgroundStyle = {
                    Color3 = surface200.Color3,
                    Transparency = if tbl1.transparent then 1 else surface200.Transparency
                },
                onActivated = tbl1.onActivated
            }, { tbl1.children }),
            Title = React.createElement(
                Foundation.Text,
                {
                    tag = "size-full-0 auto-y text-caption-small text-truncate-end content-muted",
                    Text = tbl1.title,
                    LayoutOrder = 2
                }
            )
        }
    )
end
return ItemSlotCardBase
