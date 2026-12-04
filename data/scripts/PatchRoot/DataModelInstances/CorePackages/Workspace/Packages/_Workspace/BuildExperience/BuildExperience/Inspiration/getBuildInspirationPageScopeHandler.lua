-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCoreSystem = require(BuildExperienceParent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local function getBuildInspirationPageScopeHandler(arg1, str1: string, name: string)
    local configKey = arg1.configKey
    local var1 = if configKey then SduiCoreSystem.getSduiClientPageScope(configKey).get(str1) else nil

    if typeof(var1) == "function" then
        return var1
    end

    arg1.dependencies.logger.reportError(
        SduiErrorType.FailedToExecuteAction,
        {
            name = name,
            message = `No {str1} handler for page {configKey}`
        },
        arg1.appPage
    )
    return nil
end

return getBuildInspirationPageScopeHandler
