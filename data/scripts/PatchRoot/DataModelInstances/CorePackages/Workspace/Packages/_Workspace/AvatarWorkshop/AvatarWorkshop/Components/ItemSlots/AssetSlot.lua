-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshopParent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(AvatarWorkshopParent.React)
local Foundation = require(AvatarWorkshopParent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local function AssetSlot(tbl1)
    local var1 = useTokens()

    if tbl1.assetId then
        local image = getRbxThumb(ThumbnailType.Asset, tbl1.assetId, ThumbnailSize.Large)

        return React.createElement(Foundation.Image, { tag = "size-full-full", Image = image })
    end

    return React.createElement(React.Fragment, nil, {
        PlaceholderIcon = React.createElement(Foundation.Icon, {
            name = tbl1.placeholderIcon,
            size = IconSize.Large,
            variant = IconVariant.Filled,
            style = var1.Color.Shift.Shift_400,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 1
        }),
        PlusIconContainer = React.createElement(
            Foundation.View,
            {
                tag = "size-500-500 radius-circle bg-surface-300",
                Position = UDim2.fromScale(0.5, 0.5),
                ZIndex = 2
            },
            {
                PlusIcon = React.createElement(Foundation.Icon, {
                    name = IconName.PlusSmall,
                    size = IconSize.Small,
                    variant = IconVariant.Filled,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                })
            }
        )
    })
end

return AssetSlot
