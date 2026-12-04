-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCoreSystem = require(BuildExperienceParent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam

local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)
local getBuildInspirationPageScopeHandler = require(script.Parent.getBuildInspirationPageScopeHandler)

local function SduiOpenBuildChatWithPromptAction(arg1, _, arg2, _)
    local actionParams = arg1 and arg1.actionParams
    local stringParam = if actionParams then getStringParam(actionParams, "prompt") else nil

    if stringParam == nil or string.match(stringParam, "^%s*$") then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenBuildChatWithPrompt,
                message = "Missing or blank prompt",
                propName = "prompt"
            },
            arg2.appPage
        )
        return
    end

    local buildInspirationPageScopeHandler = getBuildInspirationPageScopeHandler(
        arg2,
        BuildInspirationPageScopeFields.OpenChatWithPrompt,
        SduiActionType.OpenBuildChatWithPrompt
    )
    if buildInspirationPageScopeHandler then
        buildInspirationPageScopeHandler(stringParam)
    end
end

return SduiOpenBuildChatWithPromptAction
