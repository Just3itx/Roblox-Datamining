-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local FFlagEnableOpenGameItemDetailsAction = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagEnableOpenGameItemDetailsAction
local FFlagSduiRemoveGamePassFromInventory = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiRemoveGamePassFromInventory
local FFlagSduiToggleGamePassVote = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiToggleGamePassVote

local SduiCoreSystem = require(ExperienceStoreServerDrivenUiParent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerExperienceStoreActions()
    local tbl1 = {
        [SduiActionType.RefreshDeveloperProducts] = {
            lazyHandler = function()
                return require(ExperienceStoreServerDrivenUi.Actions.SduiRefreshDeveloperProductsAction)
            end
        },
        [SduiActionType.OpenGameItemDetails] = FFlagEnableOpenGameItemDetailsAction and {
            lazyHandler = function()
                return require(ExperienceStoreServerDrivenUi.Actions.SduiOpenGameItemDetailsAction)
            end
        } or nil,
        [SduiActionType.RemoveGamePassFromInventory] = FFlagSduiRemoveGamePassFromInventory and {
            lazyHandler = function()
                return require(ExperienceStoreServerDrivenUi.Actions.SduiRemoveGamePassFromInventoryAction)
            end
        } or nil,
        [SduiActionType.ToggleGamePassVote] = FFlagSduiToggleGamePassVote and {
            lazyHandler = function()
                return require(ExperienceStoreServerDrivenUi.Actions.SduiToggleGamePassVoteAction)
            end
        } or nil
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(tbl1)
end

return registerExperienceStoreActions
