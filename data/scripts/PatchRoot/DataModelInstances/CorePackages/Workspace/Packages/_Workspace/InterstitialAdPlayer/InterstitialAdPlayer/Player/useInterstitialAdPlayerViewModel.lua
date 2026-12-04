-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:41:17Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local InterstitialAdPlayerParent = InterstitialAdPlayer.Parent

local VideoPlayer = require(InterstitialAdPlayerParent.VideoPlayer)
local React = require(InterstitialAdPlayerParent.React)

local AdSession = require(InterstitialAdPlayer.AdSession)
local _Environment = require(InterstitialAdPlayer.Environment)
local _InterstitialAdPlayerView = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local _types = require(InterstitialAdPlayer.types)
local useIconFontLoaded = require(InterstitialAdPlayer.Components.useIconFontLoaded)

local function fieldsOf<T>(arg1: T): T -- Luacid: unused: defined but never referenced
    return arg1
end

local function sameView(arg1, arg2)
    for value, value2 in arg1 do
        if arg2[value] ~= value2 then
            return false
        end
    end
    for value, value2 in arg2 do
        if arg1[value] ~= value2 then
            return false
        end
    end
    return true
end

local function useInterstitialAdPlayerViewModel(tbl1)
    local host = tbl1.host
    local environment = tbl1.environment
    local config = host.config

    local var1 = React.useRef(nil)
    if var1.current == nil then
        var1.current = AdSession.new(config)
    end
    local current = var1.current
    local playbackStateRef = React.useRef(nil)
    local var3 = React.useRef(Vector2.zero)
    local var4 = React.useRef(Vector2.zero)

    local view, var6 = React.useState(function()
        return current:view()
    end)
    local progress, var8 = React.useBinding(0)
    local enterFade, var10 = React.useBinding(0)
    local videoAspect, var12 = React.useState(16 / 9)
    local videoSize, var14 = React.useState(nil)

    local var15 = React.useCallback(function(tbl2)
        for _, value in tbl2 do
            if value.kind == "Measure" then
                local success, result = pcall(function()
                    environment.sink(value.event, config, host.experience)
                end)
                if not success then
                    warn(`InterstitialAdPlayer: couldn't send {value.event.name}: {result}`)
                end
            elseif value.kind == "Result" then
                host.reportResult(value.result, value.watchedSeconds)
            elseif value.kind == "ReadyToEnter" then
                host.reportReadyToEnter()
            elseif value.kind == "CloseBrowser" then
                environment.closeBrowser()
            end
        end
        var8(current:progress())
        var10(current:enterFadeProgress())
        local var15 = current:view()
        var6(function(arg1)
            return if sameView(arg1, var15) then arg1 else var15
        end)
    end, {
        current,
        config,
        host.experience,
        environment.sink,
        environment.closeBrowser,
        host.reportResult,
        host.reportReadyToEnter
    })

    React.useEffect(function()
        local tbl2 = {
            environment.heartbeat:Connect(function(dt: number)
                local current2 = playbackStateRef.current
                local var16 = if current2 then current2() else nil
                var15(
                    current:advance({
                        dt = dt,
                        position = if var16 then var16.playbackPositionMs / 1000 else 0,
                        length = if var16 and var16.videoLengthMs then var16.videoLengthMs / 1000 else 0,
                        audioLevel = if var16 then var16.audioLevel else 0,
                        nowMs = environment.nowMs(),
                        screenSize = var4.current,
                        adSize = var3.current
                    })
                )
            end),
            environment.inputBegan:Connect(function(arg1, bool1: boolean)
                if arg1.KeyCode == Enum.KeyCode.Escape then
                    if not bool1 or current.overlay ~= "ReportAd" then
                        var15(current:back("Device"))
                    end
                elseif arg1.KeyCode == Enum.KeyCode.ButtonB then
                    if not environment.isTypingText() then
                        var15(current:back("Device"))
                    end
                elseif arg1.KeyCode == Enum.KeyCode.Space and not bool1 then
                    var15(current:togglePause())
                end
            end),
            environment.leaveRequested:Connect(function()
                var15(current:back("Device"))
            end)
        }
        local var16 = host.subscribeVisibility(function(bool1: boolean)
            var15(current:setVisible(bool1, environment.nowMs()))
        end)
        return function()
            var16()
            for _, value in tbl2 do
                value:Disconnect()
            end
        end
    end, {
        var15,
        current,
        environment.heartbeat,
        environment.nowMs,
        environment.inputBegan,
        environment.isTypingText,
        environment.leaveRequested,
        host.subscribeVisibility
    })

    local controlsVisible = useIconFontLoaded(environment.preloadFonts)

    local bool1 = view.overlay == "ReportAd"
    local illegalContentReportingUrl = React.useMemo(function()
        return environment.illegalContentReportingUrl(config.creativeAssetId, host.userId)
    end, {
        environment.illegalContentReportingUrl,
        config.creativeAssetId,
        host.userId,
        bool1
    })
    return {
        view = view,
        progress = progress,
        enterFade = enterFade,
        videoAspect = videoAspect,
        videoSize = videoSize,
        controlsVisible = controlsVisible,
        advertiserLogo = config.advertiserLogo,
        ctaButtonType = config.ctaButtonType,
        advertiserName = config.advertiserName or "",
        payerName = config.payerName or "",
        learnMoreUrl = environment.learnMoreUrl,
        reportAbuse = function(str1: string, str2: string)
            return environment.reportAd(config, host.userId, str1, str2)
        end,
        illegalContentReportingUrl = illegalContentReportingUrl,
        video = {
            Component = environment.VideoDisplay,
            content = config.video,
            shouldPlay = view.isActive and not view.isHeld,
            muted = view.muted,
            playbackStateRef = playbackStateRef,
            onLoadingStateChanged = function(arg1)
                if arg1 == VideoPlayer.VideoLoadingState.Loaded then
                    var15(current:videoLoaded())
                elseif arg1 == VideoPlayer.VideoLoadingState.Failed then
                    var15(current:videoFailed())
                end
            end,
            onVideoEnded = function()
                var15(current:videoEnded())
            end,
            onAspectRatioChanged = function(num1: number)
                var12(num1)

                if current:isActive() then
                    host.requestScreenOrientation(if num1 > 1 then "Landscape" else "Portrait")
                end
            end
        },
        onScreenSize = function(arg1)
            var4.current = arg1.AbsoluteSize
        end,
        onVideoSize = function(arg1)
            var3.current = arg1.AbsoluteSize
            var14(arg1.AbsoluteSize)
        end,
        onTogglePause = function()
            var15(current:togglePause())
        end,
        onToggleMute = function()
            var15(current:toggleMute())
        end,
        onToggleMenu = function()
            var15(if current.overlay == "Menu" then current:closeOverlay() else current:openOverlay("Menu"))
        end,
        onOpenOverlay = function(arg1)
            var15(current:openOverlay(arg1))
        end,
        onClickOut = function()
            if not current:canOpenOverlay("Browser") then
                return
            end

            if environment.openBrowser(config.clickThroughUrl, function()
                if current.overlay == "Browser" then
                    var15(current:closeOverlay())
                end
            end) then
                var15(current:openOverlay("Browser"))
            end
        end,
        onCloseOverlay = function()
            var15(current:closeOverlay())
        end,
        onSkip = function()
            var15(current:skip())
        end,
        onBack = function()
            var15(current:back("Button"))
        end,
        onOpenExternally = environment.openExternally
    }
end

return useInterstitialAdPlayerViewModel
