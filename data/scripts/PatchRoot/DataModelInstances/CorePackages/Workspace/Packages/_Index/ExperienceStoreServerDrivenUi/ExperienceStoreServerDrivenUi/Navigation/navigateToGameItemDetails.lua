-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local AppPage = require(ExperienceStoreServerDrivenUiParent.RobloxAppEnums).AppPage
local SduiLoadTimer = require(ExperienceStoreServerDrivenUiParent.SduiSharedUtilities).SduiLoadTimer
local _GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)

local function navigateToGameItemDetails(arg1, arg2)
    local pageTimer = SduiLoadTimer.createLoadTimer(AppPage.GameItemDetails)
    pageTimer.start("navigate")

    fetchGameItemDetailsPageIfNeeded(arg2, pageTimer, true)

    arg1.push(
        AppPage.GameItemDetails,
        {
            itemType = arg2.itemType,
            itemId = arg2.itemId,
            universeId = arg2.universeId,
            pageTimer = pageTimer
        }
    )
end
return navigateToGameItemDetails
