-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUiParent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent

local CentralOverlay = require(ExperienceStoreServerDrivenUiParent.CentralOverlay)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)
local Foundation = require(ExperienceStoreServerDrivenUiParent.Foundation)
local localizeStrings = require(ExperienceStoreServerDrivenUiParent.Localization).localizeStrings
local CentralOverlayType = require(ExperienceStoreServerDrivenUiParent.RobloxAppEnums).CentralOverlayType
local Signals = require(ExperienceStoreServerDrivenUiParent.Signals)
local getSduiPageEntrySnackbarStore = require(ExperienceStoreServerDrivenUiParent.SduiSharedUtilities).getSduiPageEntrySnackbarStore

local SduiCoreSystem = require(ExperienceStoreServerDrivenUiParent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

local tbl1 = ({})

local function showSnackbarIfRevokeFails(str1: string, arg1)
    local var1 = DataHydration.Game.getGamePassStore(false).revokeOwnership(str1)

    local tbl2 = {}
    local bool1 = false
    local function stopWatching() -- Luacid: Inlined by compiler; 1 call site recovered
        bool1 = true
        local var2 = tbl1[tbl2]
        tbl1[tbl2] = nil
        if var2 then
            var2()
        end
    end

    local effect = Signals.createEffect(function(arg2)
        local var2 = var1(arg2)
        if var2 == nil then
            return
        end

        stopWatching()
        local configKey = arg1.configKey
        if var2.type ~= "error" or not configKey then
            return
        end
        local success, result = pcall(function()
            getSduiPageEntrySnackbarStore().show(configKey, {
                title = arg1.dependencies.localization:Format("Feature.Item.Message.ItemNotDeleted"),
                icon = Foundation.Enums.IconName.X
            })
        end)
        if not success then
            arg1.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {
                    name = SduiActionType.RemoveGamePassFromInventory,
                    message = tostring(result)
                },
                arg1.appPage
            )
        end
    end)
    if bool1 then
        effect()
    else
        tbl1[tbl2] = effect
    end
end

local function SduiRemoveGamePassFromInventoryAction(arg1, _, arg2)
    local actionParams = arg1 and arg1.actionParams
    if actionParams == nil then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.RemoveGamePassFromInventory,
                message = "Missing actionParams"
            },
            arg2.appPage
        )
        return
    end

    local gamePassId = actionParams.gamePassId
    if gamePassId == nil then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.RemoveGamePassFromInventory,
                message = "Missing gamePassId"
            },
            arg2.appPage
        )
        return
    end

    local var1 = localizeStrings(arg2.dependencies.localization, {
        title = "Feature.Item.Label.DeleteThisItem",
        body = "Feature.Item.Label.DeleteFromInventoryPermanently",
        confirmButtonText = "Feature.Catalog.Action.Delete"
    })

    local dispatch = arg2.dependencies.dispatch
    dispatch(
        SetCentralOverlay(CentralOverlayType.ConfirmationDialog, {
            title = var1.title,
            body = var1.body,
            confirmButtonText = var1.confirmButtonText,
            confirmButtonVariant = Foundation.Enums.ButtonVariant.Alert,
            disablePortal = false,
            showCloseButton = true,
            onConfirm = function()
                showSnackbarIfRevokeFails(tostring(gamePassId), arg2)
                dispatch(CloseCentralOverlay())
            end,
            onCancel = function()
                dispatch(CloseCentralOverlay())
            end
        })
    )
end
return SduiRemoveGamePassFromInventoryAction
