-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local SduiSurfaceLoadTimeTracker = require(BuildExperienceParent.SduiSharedUtilities).SduiSurfaceLoadTimeTracker

local function createBuildInspirationPageTimer(str1: string, eventName: string, page: string)
    local loadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        str1,
        {
            eventName = eventName,
            metadata = { page = page }
        }
    )
    loadTimerWithSurfaceLoadTime.start(page)
    if page == "mount" then
        loadTimerWithSurfaceLoadTime.logRenderStarted()
    end
    return loadTimerWithSurfaceLoadTime
end

return createBuildInspirationPageTimer
