-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:51:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceUIKitParent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local _Foundation = require(AvatarExperienceUIKitParent.Foundation)

local FFlagAXCategoryTabFullRowTapArea = require(AvatarExperienceUIKitParent.AvatarExperienceFlags).FFlagAXCategoryTabFullRowTapArea

local function getFixedTabHeight(arg1)
    return if FFlagAXCategoryTabFullRowTapArea then arg1.Size.Size_1000 else arg1.Size.Size_800
end

return getFixedTabHeight
