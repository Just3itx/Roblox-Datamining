-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:11:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local VideoUtilsParent = VideoUtils.Parent

local React = require(VideoUtilsParent.React)
local Responsive = require(VideoUtilsParent.Responsive)
local useNavigationFocus = require(VideoUtilsParent.Navigation).useNavigationFocus

local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local FeedVideoPlaybackContext = require(script.Parent.FeedVideoPlaybackContext)
local _VideoPlaybackDetectionMethod = require(script.Parent.VideoPlaybackDetectionMethod)
local _ViewportVideoAutoplayController = require(script.Parent.ViewportVideoAutoplayController)

local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(VideoUtilsParent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppVideoAutoplayFeedElection = require(VideoUtilsParent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(VideoUtilsParent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = require(VideoUtilsParent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FFlagLuaAppVideoAutoplayPause = require(VideoUtilsParent.SharedFlags).FFlagLuaAppVideoAutoplayPause
local FFlagEnableOnScreenAPIIntegration = require(VideoUtilsParent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(VideoUtilsParent.RobloxAppNavigation).useIsRouteOnScreen else nil

local function useFeedVideoPlaybackContext(bool1: boolean?, bool2: boolean?, arg1, arg2, bool3: boolean?, bool4: boolean?)
    local var1 = if FFlagEnableOnScreenAPIIntegration then useIsRouteOnScreen() else useNavigationFocus()
    local bool5 = if FFlagLuaAppSuppressVideoDetectorDuringScroll then Responsive.usePreferredInput() == Responsive.Input.Touch else nil
    local var2 = nil
    local var3 = nil
    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        local var4
        var2, var4 = React.useState(false)
        var3 = var4
    end
    local var4 = if FFlagLuaAppVideoAutoplayPause and bool3 == true then true else nil
    local bool6 = not (FFlagLuaAppVideoAutoplayPause and var4) and not var1
    local var5 = FFlagLuaAppSuppressVideoDetectorDuringScroll and var2 == true

    local var6 = React.useMemo(function()
        return FeedVideoPlaybackContext.new(
            if FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else bool1,
            if FFlagLuaAppVideoAutoplayFeedElection then bool2 else nil,
            if FFlagLuaAppOneByTwoHoverIdleAutoplay then arg1 else nil,
            if FFlagLuaAppSduiSearchResultsVideoPreview then arg2 else nil
        )
    end, { if FFlagLuaAppOneByTwoHoverIdleAutoplay then arg1 else bool1, if FFlagLuaAppVideoAutoplayFeedElection then bool2 else nil, if FFlagLuaAppSduiSearchResultsVideoPreview then arg2 else nil })

    local useMemo = React.useMemo
    local function func1()
        if not (bool6 or FFlagLuaAppSuppressVideoDetectorDuringScroll and var5) then
            return var6
        end

        return (setmetatable({
            videoPlaybackCoordinator = var6.videoPlaybackCoordinator,
            viewportVideoAutoplayController = var6.viewportVideoAutoplayController,
            disablePlayback = if not FFlagLuaAppSuppressVideoDetectorDuringScroll or bool6 then true else nil,
            disableDetectors = if FFlagLuaAppSuppressVideoDetectorDuringScroll and var5 then true else nil
        }, FeedVideoPlaybackContext))
    end

    local var7 = if FFlagLuaAppSuppressVideoDetectorDuringScroll then var5 else nil
    local var8 = useMemo(func1, { var6, bool6, var7 })

    if FFlagLuaAppVideoAutoplayPause then
        local bool7 = bool4 == true or var4 == true and not var1

        React.useEffect(function()
            local viewportVideoAutoplayController = var6.viewportVideoAutoplayController
            if viewportVideoAutoplayController then
                viewportVideoAutoplayController:setPaused(bool7)
            end
        end, { var6.viewportVideoAutoplayController, bool7 })
    end

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        React.useEffect(function()
            local viewportVideoAutoplayController = var6.viewportVideoAutoplayController
            if var1 and viewportVideoAutoplayController and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
                viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
            end
        end, { var6.viewportVideoAutoplayController, var1 })
    end

    local var9 = React.useCallback(function()
        if var8.viewportVideoAutoplayController then
            if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                var8.viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(bool5 == true)
            end

            var8.viewportVideoAutoplayController:onScrollStart()
        end
        if FFlagLuaAppSuppressVideoDetectorDuringScroll and bool5 and var3 then
            var3(true)
        end
    end, { var8.viewportVideoAutoplayController, if FFlagLuaAppSuppressVideoDetectorDuringScroll then bool5 else nil })

    local var10 = React.useCallback(function(num1: number)
        if FFlagLuaAppSuppressVideoDetectorDuringScroll and var3 then
            var3(false)
        end
        if var8.viewportVideoAutoplayController then
            var8.viewportVideoAutoplayController:onScrollSettled("Y", num1, nil)
        end
    end, { var8.viewportVideoAutoplayController })

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        React.useEffect(function()
            local viewportVideoAutoplayController = var8.viewportVideoAutoplayController
            if not viewportVideoAutoplayController or not bool5 then
                return
            end

            local connection = AppLifecycleObserverService.OnHide:Connect(function()
                viewportVideoAutoplayController:reset(VideoEndReason.AppBackgrounded)
            end)
            local connection2 = ExperienceService:RegisterForExperienceJoin(function()
                viewportVideoAutoplayController:reset(VideoEndReason.ExperienceLaunched)
            end)

            return function()
                connection:Disconnect()
                connection2:Disconnect()
            end
        end, { var8.viewportVideoAutoplayController, bool5 })
    end

    return var8, var9, var10
end

return useFeedVideoPlaybackContext
