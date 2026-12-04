-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:11:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local BuildModeLaunch = require(BuildExperienceParent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
local _sendBuildExperienceEvent = require(script.Parent.sendBuildExperienceEvent)
local teamCreateUtils = require(BuildExperienceParent.BuildExperiencePlaytestLaunch.teamCreateUtils)

local function getInExperienceEventIds()
    local currentExperienceProject = getCurrentExperienceProject()
    local var1 = GetPlayButtonStore().getResumeTarget(false)
    local sessionId = if var1 == nil then nil else var1.sessionId

    if var1 == nil and currentExperienceProject.placeId ~= nil and teamCreateUtils.isViewer() then
        sessionId = BuildModeLaunch:getChatSessionId(currentExperienceProject.placeId)
    end
    return {
        universeId = currentExperienceProject.universeId,
        placeId = currentExperienceProject.placeId,
        conversationId = sessionId
    }
end

return getInExperienceEventIds
