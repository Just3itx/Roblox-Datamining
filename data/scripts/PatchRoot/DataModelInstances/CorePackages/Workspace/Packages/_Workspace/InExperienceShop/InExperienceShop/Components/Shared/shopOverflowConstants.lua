-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:02:16Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceShopParent = script:FindFirstAncestor("InExperienceShop").Parent

local IconName = require(InExperienceShopParent.Foundation).Enums.IconName

return {
    OVERFLOW_ICON = IconName.ThreeDotsHorizontal,
    REPORT_ICON = "icons/actions/feedback",
    REPORT_MENU_ITEM_ID = "report",
    CONTENT_PERSONALIZATION_MENU_ITEM_ID = "personalization",
    CONTENT_PERSONALIZATION_ICON = IconName.Gear
}
