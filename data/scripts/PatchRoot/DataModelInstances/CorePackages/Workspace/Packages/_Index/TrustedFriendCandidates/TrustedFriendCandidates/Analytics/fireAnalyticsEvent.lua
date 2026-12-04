-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:10Z
-- Luau bytecode version: 14 | Luau type version: 3
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local SocialLuaAnalytics = require(TrustedFriendCandidatesParent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

local TelemetryActionList = require(script.Parent.TelemetryActionList)

return AnalyticsFactory.setUpAnalyticsFactory(
    {
        eventLists = { Telemetry = TelemetryActionList },
        analyticsImpl = {
            Telemetry = DefaultAnalyticsService.Telemetry
        }
    }
)().fireAnalyticsEvent
