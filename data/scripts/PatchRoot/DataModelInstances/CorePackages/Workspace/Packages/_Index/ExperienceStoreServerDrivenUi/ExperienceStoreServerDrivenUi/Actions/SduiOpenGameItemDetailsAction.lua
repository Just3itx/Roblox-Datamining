-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local SduiCoreSystem = require(ExperienceStoreServerDrivenUiParent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

local isGameItemType = require(ExperienceStoreServerDrivenUi.Utils.isGameItemType)
local navigateToGameItemDetails = require(ExperienceStoreServerDrivenUi.Navigation.navigateToGameItemDetails)
local navigateToLegacyGameItemPage = require(ExperienceStoreServerDrivenUi.Navigation.navigateToLegacyGameItemPage)

local FFlagEnableGameItemDetailsSdui = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagEnableGameItemDetailsSdui
local FStringGameItemDetailsIxpLayer = require(ExperienceStoreServerDrivenUi.Flags.FStringGameItemDetailsIxpLayer)

local function reportInvalidParam(arg1, propName: string, arg2) -- Luacid: unused: defined but never referenced
    arg1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
        name = SduiActionType.OpenGameItemDetails,
        message = `Invalid or missing {propName}: {tostring(arg2)}`,
        propName = propName
    }, arg1.appPage)
end

local function SduiOpenGameItemDetailsAction(arg1, arg2, arg3)
    local actionParams = arg1 and arg1.actionParams
    if actionParams == nil then
        arg3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenGameItemDetails,
                message = "Missing actionParams"
            },
            arg3.appPage
        )
        return
    end

    local itemId = actionParams.itemId
    if typeof(itemId) ~= "string" or itemId == "" then
        arg3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
            name = SduiActionType.OpenGameItemDetails,
            message = `Invalid or missing itemId: {tostring(itemId)}`,
            propName = "itemId"
        }, arg3.appPage)

        return
    end

    local itemType = actionParams.itemType
    if not isGameItemType(itemType) then
        arg3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
            name = SduiActionType.OpenGameItemDetails,
            message = `Invalid or missing itemType: {tostring(itemType)}`,
            propName = "itemType"
        }, arg3.appPage)

        return
    end

    local universeId = actionParams.universeId
    if typeof(universeId) ~= "string" or universeId == "" then
        arg3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
            name = SduiActionType.OpenGameItemDetails,
            message = `Invalid or missing universeId: {tostring(universeId)}`,
            propName = "universeId"
        }, arg3.appPage)

        return
    end

    if FStringGameItemDetailsIxpLayer ~= "" then
        require(ExperienceStoreServerDrivenUiParent.IxpServiceWrapper).IXPServiceWrapper:LogFlagLinkedUserLayerExposure(
            FStringGameItemDetailsIxpLayer
        )
    end
    local tbl1 = { itemType = itemType, itemId = itemId, universeId = universeId }

    if FFlagEnableGameItemDetailsSdui then
        navigateToGameItemDetails(arg3.dependencies.getNavigation(), tbl1)
        return
    end

    local var1 = navigateToLegacyGameItemPage(arg3, arg2, tbl1)
    if var1 ~= nil then
        arg3.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
            name = SduiActionType.OpenGameItemDetails,
            message = `Couldn't open the legacy page for item {itemId}: {var1}`
        }, arg3.appPage)
    end
end

return SduiOpenGameItemDetailsAction
