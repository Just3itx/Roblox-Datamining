-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent

local _types = require(scriptParent.types)

local num1 = game:DefineFastInt("LuaAppInterstitialAdStallTimeoutMs", 8000)

local var1 = table.freeze({ Completed = "Completed", Skipped = "Skipped", Failed = "Failed", Cancelled = "Cancelled" })

local var2 = table.freeze({ LoadFailed = 401, LoadTimeout = 402, RenderTimeout = 405, PlaybackFailed = 400 })

local tbl1 = { WhyThisAd = true, ReportAd = true, Browser = true }

local tbl2 = { 25, 50, 75 }

local module = {}
module.__index = module

module.Result = var1

module.StartTimeoutSeconds = 8
module.StallTimeoutSeconds = num1 / 1000

module.MaxFrameSeconds = 1

module.JoiningServerSeconds = 3
module.JoiningServerAfterResumeSeconds = 3

module.ViewableSeconds = 2
module.EnterFadeSeconds = 0.6

module.MaxCarriedAdvanceSeconds = 0.1

function module.new(config)
    return (setmetatable({
        config = config,
        phase = "Loading",
        result = nil,
        loaded = false,
        shown = false,
        endedBeforeShown = false,
        position = 0,
        length = 0,
        carriedAdvance = 0,
        watchedSeconds = 0,
        loadingSeconds = 0,
        stalledSeconds = 0,
        userPaused = false,
        overlay = nil,
        muted = false,
        backgrounded = false,
        toggleCount = 0,
        joiningServerUntil = config.joiningServerSeconds or module.JoiningServerSeconds,
        playSeconds = 0,
        audibleSeconds = 0,
        viewableRun = 0,
        viewableSent = false,
        quartilesSent = {},
        completeSent = false,
        backgroundCount = 0,
        backgroundSeconds = 0,
        backgroundedAtMs = nil,
        returnedAtMs = nil,
        clock = 0,
        loadedAt = nil,
        audioLevel = 0,
        maxAudioLevel = 0,
        audibleInViewSeconds = 0,
        fullScreenSeconds = 0,
        enterFade = nil,
        readySent = false
    }, module))
end

local function ms(num2: number): number -- Luacid: Inlined by compiler; 10 call sites recovered
    return math.round(num2 * 1000)
end

function module:isActive(): boolean
    return self.phase == "Loading" or self.phase == "Playing"
end

local function isCovered(arg1) -- Luacid: Inlined by compiler; 3 call sites recovered
    local backgrounded = arg1.backgrounded
    return backgrounded or arg1.overlay ~= nil and tbl1[arg1.overlay] == true
end

function module:isHeld()
    local bool1 = self.userPaused or self.backgrounded
    return bool1 or self.overlay ~= nil and tbl1[self.overlay] == true
end

local function hasClickThrough(arg1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local clickThroughUrl = arg1.config.clickThroughUrl

    return not (clickThroughUrl == nil
        or string.match(clickThroughUrl, "^https://") == nil
        or string.find(clickThroughUrl, "[<>]") ~= nil)
        and #clickThroughUrl <= 4096
end

local function progressPercent(arg1): number -- Luacid: Inlined by compiler; 3 call sites recovered
    if arg1.length <= 0 then
        return 0
    end
    return math.clamp(arg1.position / arg1.length * 100, 0, 100)
end

local function measure(arg1, tbl3)
    local tbl4 = {
        video_progress = progressPercent(arg1),
        video_length_ms = ms(arg1.length),
        video_cumulative_playtime_ms = ms(arg1.playSeconds),
        cumulative_audio_playback_duration_ms = ms(arg1.audibleSeconds),
        background_count = arg1.backgroundCount,
        cumulative_background_duration_ms = ms(arg1.backgroundSeconds),
        max_audio_level = arg1.maxAudioLevel,
        cumulative_ad_full_screen_duration_ms = ms(arg1.fullScreenSeconds),
        dwell_duration_ms = if arg1.loadedAt then ms(arg1.clock - arg1.loadedAt) else 0
    }

    local fields = tbl3.fields
    if fields then
        for k, field in fields do
            tbl4[k] = field
        end
    end
    return {
        kind = "Measure",
        event = {
            name = tbl3.name,
            fields = tbl4
        }
    }
end

local function resumed(arg1) -- Luacid: Inlined by compiler; 3 call sites recovered
    arg1.joiningServerUntil = arg1.watchedSeconds + module.JoiningServerAfterResumeSeconds
end

local function finish(arg1, cancelled, unloadReason: string, tbl3)
    if arg1.result ~= nil then
        return {}
    end
    arg1.result = cancelled
    arg1.phase = if cancelled == var1.Cancelled then "Finished" else "Entering"
    local result = {}

    if arg1.overlay == "Browser" then
        table.insert(result, { kind = "CloseBrowser" })
    end
    arg1.overlay = nil
    arg1.userPaused = false
    if tbl3 then
        for _, value in tbl3 do
            table.insert(result, value)
        end
    end
    if arg1.loaded then
        local playSeconds = if arg1.length > 0 then math.min(arg1.playSeconds, arg1.length) else arg1.playSeconds
        local num2 = ms(playSeconds)
        table.insert(
            result,
            (measure(arg1, {
                name = "ImmersiveAdUnload",
                fields = {
                    unload_reason = unloadReason,
                    video_cumulative_playtime_ms = num2,
                    cumulative_50_percent_in_view_duration_ms = num2,
                    is_viewability_measurable = true
                }
            }))
        )
    end

    table.insert(result, { kind = "Result", result = cancelled, watchedSeconds = arg1.watchedSeconds })
    return result
end

local function errorEvent(arg1, errorStage: string, errorCode: number, errorMessage: string)
    return (measure(arg1, {
        name = "ImmersiveAdVideoGenericError",
        fields = { error_stage = errorStage, error_code = errorCode, error_message = errorMessage }
    }))
end

function module:videoLoaded()
    if self.phase ~= "Loading" or self.loaded then
        return {}
    end
    self.loaded = true
    self.loadedAt = self.clock
    return { (measure(self, { name = "ImmersiveAdLoad" })) }
end

local function completion(arg1)
    return (measure(arg1, {
        name = "ImmersiveAdVideoProgress",
        fields = {
            video_progress = 100,
            average_percent_seen_pre_event = 100,
            quartile_4_audible = arg1.audioLevel,
            cumulative_100_percent_audible_time_ms = ms(arg1.audibleInViewSeconds)
        }
    }))
end

local function reportProgress(arg1, tbl3)
    local num2 = progressPercent(arg1)

    for _, videoProgress in tbl2 do
        if not (videoProgress <= num2) or arg1.quartilesSent[videoProgress] then
            continue
        end

        arg1.quartilesSent[videoProgress] = true
        table.insert(
            tbl3,
            (measure(
                arg1,
                {
                    name = "ImmersiveAdVideoProgress",
                    fields = {
                        video_progress = videoProgress,
                        average_percent_seen_pre_event = 100
                    }
                }
            ))
        )
    end

    if num2 >= 99 and not arg1.completeSent then
        arg1.completeSent = true
        table.insert(tbl3, (completion(arg1)))
    end
end

local function advancePlaying(arg1, tbl3, num2: number, num3: number, bool1: boolean, tbl4)
    arg1.watchedSeconds = math.max(arg1.watchedSeconds, tbl3.position)
    local bool2 = not arg1:isHeld()
    local bool3 = not isCovered(arg1)

    local bool4 = bool2 and tbl3.audioLevel > 0
    if bool2 then
        arg1.playSeconds += num3
        arg1.maxAudioLevel = math.max(arg1.maxAudioLevel, tbl3.audioLevel)
    end
    if bool4 then
        arg1.audibleSeconds += num3
        if bool3 then
            arg1.audibleInViewSeconds += num3
        end
    end

    if bool3 then
        arg1.fullScreenSeconds += num2
    end

    reportProgress(arg1, tbl4)

    if bool2 and bool3 and bool1 then
        arg1.viewableRun += num3
    else
        arg1.viewableRun = 0
    end
    if arg1.viewableSent or not (arg1.viewableRun >= module.ViewableSeconds) then
        return
    end

    arg1.viewableSent = true
    table.insert(
        tbl4,
        (measure(arg1, {
            name = "ImmersiveAdViewableImpression",
            fields = {
                max_50_percent_in_view_duration_ms = ms(arg1.viewableRun),
                impression_start_timestamp_ms = tbl3.nowMs - ms(arg1.viewableRun),
                impression_end_timestamp_ms = tbl3.nowMs,
                average_percent_seen = 100,
                is_viewability_measurable = true
            }
        }))
    )
end

function module:advance(tbl3)
    local result = {}
    if self.phase == "Entering" then
        if self.enterFade == nil then
            self.enterFade = 0
        else
            self.enterFade = math.min(module.EnterFadeSeconds, self.enterFade + tbl3.dt)
        end
        if not self.readySent and self.enterFade >= module.EnterFadeSeconds then
            self.readySent = true
            table.insert(result, { kind = "ReadyToEnter" })
        end
        return result
    end
    if not self:isActive() then
        return result
    end

    self.clock += tbl3.dt

    local num2 = math.min(tbl3.dt, module.MaxFrameSeconds)
    if self.returnedAtMs ~= nil then
        num2 = math.min(num2, math.max(0, tbl3.nowMs - self.returnedAtMs) / 1000)
        self.returnedAtMs = nil
    end
    local bool1 = tbl3.position > self.position
    local var3 = math.max(0, tbl3.position - self.position) + self.carriedAdvance
    local num3 = math.min(tbl3.dt, var3)
    local var4 = if self:isHeld() then 0 else math.min(var3 - num3, module.MaxCarriedAdvanceSeconds)
    self.carriedAdvance = var4
    self.position = tbl3.position
    self.length = tbl3.length
    self.audioLevel = tbl3.audioLevel

    if isCovered(self) and not self.backgrounded then
        self.backgroundSeconds += num2
    end

    if self.phase == "Loading" then
        if self.loaded and tbl3.position > 0 and not self:isHeld() then
            self.phase = "Playing"
            self.shown = true
            table.insert(
                result,
                (measure(self, {
                    name = "ImmersiveAdVideoProgress",
                    fields = {
                        video_progress = 0,
                        video_player_state = "autoplayed",
                        screen_width = tbl3.screenSize.X,
                        screen_height = tbl3.screenSize.Y,
                        ad_width = tbl3.adSize.X,
                        ad_height = tbl3.adSize.Y
                    }
                }))
            )
        elseif not self:isHeld() then
            self.loadingSeconds += num2
            if self.loadingSeconds >= (self.config.startTimeoutSeconds or module.StartTimeoutSeconds) then
                local tbl4 = if self.loaded then errorEvent(self, "render", var2.RenderTimeout, "the video loaded but showed no frame") else errorEvent(self, "load", var2.LoadTimeout, "the video didn't load")
                return (finish(self, var1.Failed, "error", { tbl4 }))
            end
        end
    end
    if self.phase == "Playing" then
        advancePlaying(self, tbl3, num2, num3, bool1, result)
        if self.endedBeforeShown then
            for _, value in self:videoEnded() do
                table.insert(result, value)
            end
            return result
        end
        self.stalledSeconds = if self:isHeld() or bool1 then 0 else self.stalledSeconds + num2
        if module.StallTimeoutSeconds > 0 and self.stalledSeconds >= module.StallTimeoutSeconds then
            if self.completeSent then
                return (finish(self, var1.Completed, "completed_auto_close", result))
            end
            table.insert(result, (errorEvent(self, "playback", var2.PlaybackFailed, "the video stopped playing")))
            return (finish(self, var1.Failed, "error", result))
        end
    end
    return result
end

function module:setVisible(backgrounded: boolean, num2: number)
    if backgrounded ~= self.backgrounded or not self:isActive() then
        return {}
    end
    if backgrounded then
        self.backgroundSeconds += math.max(0, num2 - (self.backgroundedAtMs or num2)) / 1000
        self.backgroundedAtMs = nil
        self.backgrounded = false
        self.returnedAtMs = num2
        if self.phase == "Playing" and not self:isHeld() then
            resumed(self)
        end
    else
        if not isCovered(self) then
            self.backgroundCount += 1
        end
        self.backgroundedAtMs = num2
        self.backgrounded = true

        self.viewableRun = 0
    end
    return {}
end

function module:videoEnded()
    if self.phase == "Loading" and self.loaded then
        self.endedBeforeShown = true
        return {}
    end
    if self.phase ~= "Playing" then
        return {}
    end

    if self.length > 0 then
        self.position = self.length
    end
    self.watchedSeconds = math.max(self.watchedSeconds, self.position)
    local tbl3 = {}
    reportProgress(self, tbl3)
    if not self.completeSent then
        self.completeSent = true
        table.insert(tbl3, (completion(self)))
    end
    return (finish(self, var1.Completed, "completed_auto_close", tbl3))
end

function module:videoFailed()
    if self.phase == "Loading" then
        return (finish(self, var1.Failed, "error", { (errorEvent(self, "load", var2.LoadFailed, "the video couldn't load")) }))
    elseif self.phase ~= "Playing" then
        return {}
    end
    return (finish(
        self,
        var1.Failed,
        "error",
        { (errorEvent(self, "playback", var2.PlaybackFailed, "the video failed while playing")) }
    ))
end

local function holdsControls(arg1): boolean -- Luacid: Inlined by compiler; 3 call sites recovered
    return not (arg1.overlay == nil) and arg1.overlay ~= "Browser"
end

local function closeBrowser(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    local var3 = arg1:closeOverlay()
    table.insert(var3, { kind = "CloseBrowser" })
    return var3
end

function module:togglePause()
    if self.overlay == "Menu" then
        self.overlay = nil
        return {}
    elseif self.overlay == "Browser" then
        return closeBrowser(self)
    end

    if self.phase ~= "Playing" or self.overlay ~= nil then
        return {}
    end
    self.userPaused = not self.userPaused
    self.toggleCount += 1

    self.viewableRun = 0
    if self.userPaused then
        return { (measure(self, { name = "ImmersiveAdVideoPause" })) }
    end

    resumed(self)
    return { (measure(self, { name = "ImmersiveAdVideoResume" })) }
end

function module:toggleMute()
    if not self:isActive() or holdsControls(self) then
        return {}
    end
    self.muted = not self.muted

    if not self.shown then
        return {}
    end

    return { (measure(self, { name = if self.muted then "ImmersiveAdVideoMute" else "ImmersiveAdVideoUnmute" })) }
end

function module:canOpenOverlay(overlay: string): boolean
    return if self:isActive() and self.overlay ~= overlay and (self.overlay == nil or self.overlay == "Menu") then overlay ~= "Browser" or hasClickThrough(self) else false
end

function module:openOverlay(overlay: string)
    if not self:canOpenOverlay(overlay) then
        return {}
    end
    if tbl1[overlay] then
        if not self.backgrounded then
            self.backgroundCount += 1
        end
        self.viewableRun = 0
    end
    self.overlay = overlay

    if not self.shown then
        return {}
    end

    if overlay == "Browser" then
        return { (measure(self, { name = "ImmersiveAdClickCTA", fields = { click_element = "cta_button", is_end_card_visible = false } })) }
    end

    if overlay ~= "WhyThisAd" then
        return {}
    end

    return { (measure(self, { name = "ImmersiveAdClickCTA", fields = { click_element = "ad_info", is_end_card_visible = false } })) }
end

function module:closeOverlay()
    local overlay = self.overlay
    if overlay == nil then
        return {}
    end
    self.overlay = nil
    if tbl1[overlay] and not self.userPaused then
        resumed(self)
    end

    return {}
end

function module:canSkip(): boolean
    local skipAfterSeconds = self.config.skipAfterSeconds
    return self.phase == "Playing" and skipAfterSeconds ~= nil and skipAfterSeconds <= self.watchedSeconds
end

function module.skip(arg1)
    if holdsControls(arg1) or not arg1:canSkip() then
        return {}
    end
    return (finish(arg1, var1.Skipped, "skip"))
end

function module:back(str1: string)
    if not self:isActive() then
        return {}
    elseif str1 == "Device" and self.overlay ~= nil then
        if self.overlay == "Browser" then
            return closeBrowser(self)
        end

        return (self:closeOverlay())
    elseif holdsControls(self) then
        return {}
    else
        return (finish(self, var1.Cancelled, if str1 == "Button" then "close_button" else "system_back"))
    end
end

local function showsJoiningServer(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    if arg1.phase == "Finished" or arg1.phase == "Entering" then
        return arg1.result ~= var1.Cancelled
    end

    return arg1.phase == "Playing" and not (arg1:isHeld() or arg1:canSkip()) and arg1.watchedSeconds < arg1.joiningServerUntil
end

function module:view()
    return {
        isActive = self:isActive(),
        isHeld = self:isHeld(),
        userPaused = self.userPaused,
        overlay = self.overlay,
        muted = self.muted,
        hasClickThrough = hasClickThrough(self),
        isSkippable = self.config.skipAfterSeconds ~= nil,
        canSkip = self:canSkip(),
        secondsUntilSkip = math.max(0, math.ceil((self.config.skipAfterSeconds or 0) - self.watchedSeconds)),
        showsJoiningServer = showsJoiningServer(self),
        toggleCount = self.toggleCount
    }
end

function module.progress(arg1): number
    return progressPercent(arg1) / 100
end

function module:enterFadeProgress()
    if self.enterFade then
        return self.enterFade / module.EnterFadeSeconds
    end

    return 0
end

return module
