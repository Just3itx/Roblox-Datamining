-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:02:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShopParent = script:FindFirstAncestor("InExperienceShop").Parent

local UnifiedLoggingSurface = require(InExperienceShopParent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface

local Constants = require(script.Parent.Constants)
local _UnifiedEventEnums = require(InExperienceShopParent.UnifiedEventEnums)

local function getShopUnifiedLoggingSurface(str1: string?)
    if str1 == Constants.ShopPageType.Home then
        return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_HOME
    end

    if str1 == Constants.ShopPageType.Search then
        return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_SEARCH
    end

    return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_DETAILS
end

return getShopUnifiedLoggingSurface
