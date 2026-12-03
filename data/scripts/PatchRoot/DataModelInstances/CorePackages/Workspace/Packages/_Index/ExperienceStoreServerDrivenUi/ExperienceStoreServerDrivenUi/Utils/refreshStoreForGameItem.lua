-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)

local GameItemDetailsStoreRefreshSkippedCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsStoreRefreshSkippedCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)

local Players = game:GetService("Players")

local function refreshStoreForGameItem(arg1)
    if arg1.itemType == GameItemType.GamePass then
        DataHydration.Game.getGamePassStore(false).fetchPassesForUniverse(arg1.universeId)
        return
    end

    if arg1.itemType ~= GameItemType.DeveloperProduct then
        return
    end
    local var1 = DataHydration.Game.getGameInfoStore(false).getGameInfo(arg1.universeId).data(false)
    local rootPlaceId = var1 and var1.rootPlaceId
    local localPlayer = Players.LocalPlayer
    if rootPlaceId == nil then
        if var1 ~= nil then
            logCounter(GameItemDetailsStoreRefreshSkippedCounter)
        end
        return
    end
    if localPlayer == nil then
        return
    end
    DataHydration.Game.getGameDeveloperProductStore(false).fetchStatuses(
        tostring(localPlayer.UserId),
        tostring(rootPlaceId)
    )
end

return refreshStoreForGameItem
