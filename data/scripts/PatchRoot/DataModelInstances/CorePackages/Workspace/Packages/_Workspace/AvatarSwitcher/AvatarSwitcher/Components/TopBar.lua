-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarSwitcherParent = script:FindFirstAncestor("AvatarSwitcher").Parent

local React = require(AvatarSwitcherParent.React)
local Foundation = require(AvatarSwitcherParent.Foundation)
local useLocalization = require(AvatarSwitcherParent.Localization).Hooks.useLocalization
local FFlagAlignSideSheetWindowCloseRight = require(AvatarSwitcherParent.SharedFlags).FFlagAlignSideSheetWindowCloseRight

local function TopBar(tbl1)
    local var1 = useLocalization({ headerText = "Feature.AvatarSwitcher.Heading.SwitchAvatar" })

    return (React.createElement(Foundation.View, {
        tag = {
            ["row flex-x-between align-y-center gap-medium size-full-1200 padding-x-medium"] = FFlagAlignSideSheetWindowCloseRight,
            ["row align-y-center gap-medium size-full-1200 padding-x-medium"] = not FFlagAlignSideSheetWindowCloseRight
        }
    }, {
        CloseButton = if FFlagAlignSideSheetWindowCloseRight and tbl1.hideClose then nil else React.createElement(
            Foundation.Image,
            {
                tag = "size-600 radius-small",
                Image = "icons/navigation/close",
                onActivated = tbl1.onClose,
                LayoutOrder = if FFlagAlignSideSheetWindowCloseRight then 2 else nil
            }
        ),
        HeaderText = React.createElement(Foundation.Text, {
            tag = "auto-x text-title-large",
            Text = var1.headerText,
            LayoutOrder = if FFlagAlignSideSheetWindowCloseRight then 1 else 2
        })
    }))
end

return TopBar
