-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:41:35Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local SocialCarouselParent = SocialCarousel.Parent
local React = require(SocialCarouselParent.React)
local RoactUtils = require(SocialCarouselParent.RoactUtils)

local AppEventIngestService = require(SocialCarouselParent.RoactServiceTags).AppEventIngestService
local RoactAnalytics = require(SocialCarouselParent.RoactServiceTags).RoactAnalytics
local useRoactService = require(SocialCarouselParent.RobloxAppHooks).useRoactService
local useThrottledCallback = RoactUtils.Hooks.useThrottledCallback

local _Enums = require(SocialCarousel.Common.Enums)

local SocialCarouselContext = require(SocialCarousel.Contexts.SocialCarouselContext)
local useSocialCarouselList = require(SocialCarousel.Hooks.useSocialCarouselList)
local useFriendRequestPresencePolling = require(SocialCarousel.Hooks.useFriendRequestPresencePolling)
local useSocialCarouselUnifiedLogging = require(SocialCarousel.Analytics.useSocialCarouselUnifiedLogging)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselLoadTimer = require(SocialCarousel.Analytics.useSocialCarouselLoadTimer)

local _AnalyticsTypes = require(SocialCarousel.Analytics.AnalyticsTypes)

local num1 = game:DefineFastInt("FriendCarouselRefreshThrottleInterval", 3)
local FFlagSocialCarouselShareQREnabled = require(SocialCarouselParent.SharedFlags).FFlagSocialCarouselShareQREnabled
local FFlagMobileGameJoinCardVideo = require(SocialCarouselParent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagSocialCarouselBuildPresence = require(SocialCarouselParent.SharedFlags).FFlagSocialCarouselBuildPresence
local FFlagSocialCarouselInGameTitleMarquee = require(SocialCarouselParent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagShowRequestsInCarouselForAllUsers = require(SocialCarouselParent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers

local Carousel = require(SocialCarousel.Components.Carousel)

return function(tbl1)
    local appAnalytics = useRoactService(RoactAnalytics)
    local eventIngest = useRoactService(AppEventIngestService)
    local var3 = useSocialCarouselAnalytics()
    local var4 = useSocialCarouselLoadTimer(var3.reportLoadingEvent)
    local var5 = React.useRef(os.clock())
    local var6 = useSocialCarouselList(tbl1.roduxKey, tbl1.customTileList)
    local var7 = if FFlagShowRequestsInCarouselForAllUsers then React.useRef(nil) else nil

    if FFlagShowRequestsInCarouselForAllUsers then
        useFriendRequestPresencePolling(
            var6.friendRequests or {},
            tbl1.refreshSignal,
            if tbl1.unifiedLogging then tbl1.unifiedLogging.scrollViewPositionChangedSignal else nil,
            var7
        )
    end

    local openGameJoinCardUserId, var9 = React.useState(nil)
    local var10 = var9
    local var11, var12

    if FFlagSocialCarouselBuildPresence then
        var11, var12 = React.useState(nil)
    else
        var11 = nil
        var12 = nil
    end

    local var13 = React.useRef(nil)
    local var14 = if FFlagSocialCarouselInGameTitleMarquee then React.useRef(nil) else nil

    local var15 = React.useCallback(function(current)
        if typeof(current) == "function" then
            current = current(var13.current)
        end

        var13.current = current
        var10(current)
    end, { var10 })
    local unifiedLogging = useSocialCarouselUnifiedLogging(appAnalytics, eventIngest, tbl1.unifiedLogging, var6, var5)

    local var17 = useThrottledCallback(function()
        var6.refreshFriendsList()
    end, num1)

    React.useEffect(function()
        if not tbl1.refreshSignal then
            return
        end

        tbl1.refreshSignal:connect(var17)
    end, { tbl1.refreshSignal })

    local createElement = React.createElement
    local provider = SocialCarouselContext.Provider
    local tbl2 = { value = 0 }
    local value = {
        eventIngest = eventIngest,
        appAnalytics = appAnalytics,
        hideCarouselHeader = tbl1.hideCarouselHeader,
        openGameJoinCardUserId = openGameJoinCardUserId,
        joinPopoverUserIdRef = if FFlagSocialCarouselInGameTitleMarquee then var13 else nil,
        joinSheetUserIdRef = 0,
        setOpenGameJoinCardUserId = 0,
        openBuildCardUserId = 0,
        setOpenBuildCardUserId = 0,
        unifiedLogging = 0,
        sortAnalyticsData = 0,
        friendRequestCount = 0,
        recommendationCount = 0,
        friendCount = 0,
        tiles = 0,
        isLoading = 0,
        onSuccessfulRender = 0,
        selectionOrderBase = 0,
        source = 0,
        navigateToQRCodePage = 0,
        isJoinCardVideoEnabled = 0,
        videoPlaybackContext = 0
    }

    if not FFlagSocialCarouselInGameTitleMarquee then
        var14 = nil
    end

    value.joinSheetUserIdRef = var14
    if not FFlagSocialCarouselInGameTitleMarquee then
        var15 = var10
    end

    value.setOpenGameJoinCardUserId = var15

    if not FFlagSocialCarouselBuildPresence then
        var11 = nil
    end

    value.openBuildCardUserId = var11
    if not FFlagSocialCarouselBuildPresence then
        var12 = nil
    end

    value.setOpenBuildCardUserId = var12
    value.unifiedLogging = unifiedLogging
    value.sortAnalyticsData = tbl1.sortAnalyticsData
    value.friendRequestCount = var6.friendRequestCount
    value.recommendationCount = var6.recommendationCount
    value.friendCount = var6.friendCount
    value.tiles = var6.tiles
    value.isLoading = var6.isLoading
    value.onSuccessfulRender = var4.onSuccessfulRender
    value.selectionOrderBase = tbl1.selectionOrderBase
    value.source = tbl1.source
    value.navigateToQRCodePage = if FFlagSocialCarouselShareQREnabled then tbl1.navigateToQRCodePage else nil
    value.isJoinCardVideoEnabled = if FFlagMobileGameJoinCardVideo then tbl1.isJoinCardVideoEnabled else nil
    value.videoPlaybackContext = if FFlagMobileGameJoinCardVideo then tbl1.videoPlaybackContext else nil
    tbl2.value = value

    local tbl4 = { Carousel = 0 }
    local createElement2 = React.createElement
    local var18 = Carousel
    local tbl5 = {
        appCompositionEnabled = tbl1.appCompositionEnabled,
        carouselFrameRef = 0
    }

    if not FFlagShowRequestsInCarouselForAllUsers then
        var7 = nil
    end

    tbl5.carouselFrameRef = var7
    tbl4.Carousel = createElement2(var18, tbl5)
    return createElement(provider, tbl2, tbl4)
end
