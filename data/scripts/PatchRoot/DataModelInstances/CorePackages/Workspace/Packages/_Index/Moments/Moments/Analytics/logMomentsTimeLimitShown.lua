-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:42:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local Analytics = require(MomentsParent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames

local function logMomentsTimeLimitShown(num1: number)
    local limitState = if num1 == 0 then "moments_off" else "time_up"
    Analytics.fireAnalyticsEvent(
        EventNames.MomentsTimeLimitShown,
        {
            limitState = limitState,
            limitMinutes = tostring(math.floor(num1 / 60))
        }
    )
    Analytics.reportMomentsTimeLimitShown(limitState)
end

return logMomentsTimeLimitShown
