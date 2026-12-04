-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local SduiCoreSystem = require(BuildExperienceParent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerBuildSduiActions()
    local tbl1 = {
        [SduiActionType.OpenBuildChatWithPrompt] = {
            lazyHandler = function()
                return require(BuildExperience.Inspiration.SduiOpenBuildChatWithPromptAction)
            end
        },
        [SduiActionType.OpenBuildInspirationSeeMore] = {
            lazyHandler = function()
                return require(BuildExperience.Inspiration.SduiOpenBuildInspirationSeeMoreAction)
            end
        }
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(tbl1)
end

return registerBuildSduiActions
