-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:21:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ServerDrivenUiParent = script:FindFirstAncestor("ServerDrivenUi").Parent

local navigateToDevStoreSeeAll = require(ServerDrivenUiParent.ExperienceStoreServerDrivenUi).navigateToDevStoreSeeAll

local SduiCoreSystem = require(ServerDrivenUiParent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(arg1, _, arg2, _)
    local actionParams = arg1 and arg1.actionParams or nil
    if actionParams == nil then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenExperienceStoreSeeAll,
                message = "Missing actionParams"
            },
            arg2.appPage
        )
        return
    end

    local universeId = actionParams.universeId
    if typeof(universeId) == "string" and universeId ~= "" then
        navigateToDevStoreSeeAll(arg2.dependencies.getNavigation(), universeId)
        return
    end

    arg2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
        name = SduiActionType.OpenExperienceStoreSeeAll,
        message = `Invalid or missing universeId: {tostring(universeId)}`,
        propName = "universeId"
    }, arg2.appPage)
end
