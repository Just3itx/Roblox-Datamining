-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local UserLib = require(GroupsParent.UserLib)
local _ChatHeaderView = require(script.Parent.ChatHeaderView)
local useChatOverflowMenu = require(script.Parent.Parent.useChatOverflowMenu)

local function useChatHeaderViewModel(tbl1)
    local var1 = useChatOverflowMenu(tbl1.overflowActions)

    local isUserIcon = tbl1.iconType == "user"
    local icon = if isUserIcon then UserLib.Utils.getRbxthumbWithTypeSizeAndOptions(
        tostring(tbl1.iconTargetId),
        UserLib.Utils.Constants.RbxthumbTypes.AvatarHeadShot,
        150
    ) else `rbxassetid://{tbl1.iconTargetId}`
    return {
        title = tbl1.title,
        subtitle = tbl1.subtitle,
        icon = icon,
        isUserIcon = isUserIcon,
        ctaButton = tbl1.ctaButton,
        onClick = tbl1.onClick,
        menuItems = var1.menuItems,
        isMenuOpen = var1.isMenuOpen,
        onToggleMenu = var1.onToggleMenu,
        onCloseMenu = var1.onCloseMenu,
        LayoutOrder = tbl1.LayoutOrder,
        testId = tbl1.testId or "--groups-chat-header"
    }
end

return useChatHeaderViewModel
