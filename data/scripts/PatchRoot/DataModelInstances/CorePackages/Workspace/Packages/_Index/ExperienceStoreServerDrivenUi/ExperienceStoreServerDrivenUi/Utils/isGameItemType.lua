-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")

local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function isGameItemType(arg1): boolean
    return arg1 == GameItemType.GamePass or arg1 == GameItemType.DeveloperProduct or arg1 == GameItemType.Subscription
end

return isGameItemType
