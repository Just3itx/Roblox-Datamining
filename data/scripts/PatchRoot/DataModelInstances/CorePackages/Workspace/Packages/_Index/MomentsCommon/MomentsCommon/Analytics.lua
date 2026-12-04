-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:02:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local EventNames = require(script.EventNames)
local FunnelEventNames = require(script.FunnelEventNames)
local RecommendationSource = require(script.RecommendationSource)
local SessionManager = require(script.SessionManager)
local _Types = require(script.Types)
local fireAnalyticsEvent = require(script.fireAnalyticsEvent)
local fireFunnelAnalyticsEvent = require(script.fireFunnelAnalyticsEvent)
local reportMomentSkip = require(script.reportMomentSkip)
local reportMusicSearchCounts = require(script.reportMusicSearchCounts)
local reportMomentsRealtimeEvent = require(script.reportMomentsRealtimeEvent)
local reportMomentsCommentsRealtime = require(script.reportMomentsCommentsRealtime)
local createMomentsSessionHeartbeat = require(script.createMomentsSessionHeartbeat)

return {
    EventNames = EventNames,
    FunnelEventNames = FunnelEventNames,
    RecommendationSource = RecommendationSource,
    SessionManager = SessionManager,
    fireAnalyticsEvent = fireAnalyticsEvent,
    fireFunnelAnalyticsEvent = fireFunnelAnalyticsEvent,
    reportMomentSkip = reportMomentSkip,
    reportMusicSearchCounts = reportMusicSearchCounts,
    reportMomentsFeedLoadAttempt = reportMomentsRealtimeEvent.reportMomentsFeedLoadAttempt,
    reportMomentsFeedLoadMore = reportMomentsRealtimeEvent.reportMomentsFeedLoadMore,
    reportMomentsFeedMediaLoad = reportMomentsRealtimeEvent.reportMomentsFeedMediaLoad,
    reportMomentsFeedState = reportMomentsRealtimeEvent.reportMomentsFeedState,
    reportMomentsSurfaceLoadAbort = reportMomentsRealtimeEvent.reportMomentsSurfaceLoadAbort,
    reportMomentsViewBegan = reportMomentsRealtimeEvent.reportMomentsViewBegan,
    reportMomentsSessionStarted = reportMomentsRealtimeEvent.reportMomentsSessionStarted,
    reportMomentsSessionEnded = reportMomentsRealtimeEvent.reportMomentsSessionEnded,
    reportMomentsSessionHeartbeat = reportMomentsRealtimeEvent.reportMomentsSessionHeartbeat,
    reportMomentsEngagement = reportMomentsRealtimeEvent.reportMomentsEngagement,
    reportMomentsCreationStep = reportMomentsRealtimeEvent.reportMomentsCreationStep,
    createMomentsSessionHeartbeat = createMomentsSessionHeartbeat,
    reportMomentsFeedItemsReceived = reportMomentsRealtimeEvent.reportMomentsFeedItemsReceived,
    reportMomentsFeedItemFiltered = reportMomentsRealtimeEvent.reportMomentsFeedItemFiltered,
    reportMomentsPublishedWithEdit = reportMomentsRealtimeEvent.reportMomentsPublishedWithEdit,
    reportMomentsPublishedEditCount = reportMomentsRealtimeEvent.reportMomentsPublishedEditCount,
    reportMomentsPublishedByCaptureType = reportMomentsRealtimeEvent.reportMomentsPublishedByCaptureType,
    reportMomentsEditToolOpened = reportMomentsRealtimeEvent.reportMomentsEditToolOpened,
    reportMomentsEditToolAbandoned = reportMomentsRealtimeEvent.reportMomentsEditToolAbandoned,
    reportMomentsGenerateText = reportMomentsRealtimeEvent.reportMomentsGenerateText,
    reportMomentsPostInsightsRequest = reportMomentsRealtimeEvent.reportMomentsPostInsightsRequest,
    reportMomentsPostInsightsRequestLatency = reportMomentsRealtimeEvent.reportMomentsPostInsightsRequestLatency,
    reportMomentsTimeLimitShown = reportMomentsRealtimeEvent.reportMomentsTimeLimitShown,
    reportMomentsEngagementToastShown = reportMomentsRealtimeEvent.reportMomentsEngagementToastShown,
    reportMomentsComments = reportMomentsCommentsRealtime.reportMomentsComments,
    reportMomentsCommentAction = reportMomentsCommentsRealtime.reportMomentsCommentAction
}
