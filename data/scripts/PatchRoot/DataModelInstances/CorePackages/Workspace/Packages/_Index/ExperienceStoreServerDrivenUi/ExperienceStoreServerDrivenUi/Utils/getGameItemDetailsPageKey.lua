-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")

local _GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function getGameItemDetailsPageKey(arg1, str1: string): string
    return `GameItemDetails_{arg1}_{str1}`
end

return getGameItemDetailsPageKey
