-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:02:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
game:DefineFastString("ExperienceStateReplaySourceClockFps", "")
game:DefineFastFlag("ExperienceStateReplayFixedStepSourceClock", false)
game:DefineFastInt("ExperienceStateReplaySourceClockOutputFps", 0)

local num1 = game:DefineFastInt("ExperienceStateReplaySourceClockFirstFrame", -1)

local num2 = game:DefineFastInt("ExperienceStateReplaySourceClockLastFrame", -1)

local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)

local module = {}

function module.fixedStepFrameOffset(arg1, arg2, arg3): number
    return math.floor(arg1 * arg2 / arg3 + 1e-9)
end

function module.resolveRange(minLoadedFrameNumber, maxLoadedFrameNumber, arg1, arg2)
    if minLoadedFrameNumber == nil or maxLoadedFrameNumber == nil or maxLoadedFrameNumber < minLoadedFrameNumber then
        return nil
    end
    if not (arg1 >= 0) then
        arg1 = minLoadedFrameNumber
    end

    if not (arg2 >= 0) then
        arg2 = maxLoadedFrameNumber
    end

    if arg1 < minLoadedFrameNumber or maxLoadedFrameNumber < arg2 or arg2 < arg1 then
        return nil
    end
    return arg1, arg2
end

function module.start(arg1, callback, callback2, arg2)
    local function reportFailure(str1: string) -- Luacid: Inlined by compiler; 5 call sites recovered
        warn("[SOURCECLOCK] failed: " .. str1)
        if callback2 then
            callback2(str1)
        end
    end
    local var1 = tonumber(game:GetFastString("ExperienceStateReplaySourceClockFps"))
    if var1 == nil or var1 <= 0 then
        warn("[SOURCECLOCK] failed: missing or invalid source fps")
        if callback2 then
            callback2("missing or invalid source fps")
        end

        return
    end

    local fastFlag = game:GetFastFlag("ExperienceStateReplayFixedStepSourceClock")
    local num3 = if fastFlag then game:GetFastInt("ExperienceStateReplaySourceClockOutputFps") else 0
    local num4 = if fastFlag then game:GetFastInt("ExperienceStateReplaySourceClockFirstFrame") else num1
    local num5 = if fastFlag then game:GetFastInt("ExperienceStateReplaySourceClockLastFrame") else num2

    if fastFlag and num3 <= 0 then
        warn("[SOURCECLOCK] failed: missing or invalid output fps")
        if callback2 then
            callback2("missing or invalid output fps")
        end

        return
    end
    local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
    local RunService = game:GetService("RunService")
    if fastFlag and arg2 then
        ExperienceStateRecordingService = arg2.recordingService or ExperienceStateRecordingService
        RunService = arg2.runService or RunService
    end
    local function noteFrameApplied() -- Luacid: Inlined by compiler; 2 call sites recovered
        if arg1.noteSourceClockFrameApplied then
            arg1.noteSourceClockFrameApplied()
        end
    end

    local bool1 = false
    local bool2 = false
    local num6 = 0

    local num7 = 0
    local var2 = nil

    local bool3 = false
    local var3 = Enum.RenderPriority.Camera.Value - 1

    RunService:BindToRenderStep("ReplaySourceClock", var3, function(arg3)
        if bool3 or arg1.state.Loading then
            return
        end

        local minLoadedFrameNumber = arg1.minLoadedFrameNumber
        local maxLoadedFrameNumber = arg1.maxLoadedFrameNumber
        if minLoadedFrameNumber == nil or maxLoadedFrameNumber == nil then
            return
        end

        local first, last = module.resolveRange(minLoadedFrameNumber, maxLoadedFrameNumber, num4, num5)
        if first == nil or last == nil then
            RunService:UnbindFromRenderStep("ReplaySourceClock")
            reportFailure(string.format("requested range outside loaded %d..%d", minLoadedFrameNumber, maxLoadedFrameNumber))
            return
        end

        if not bool1 then
            local success, result = pcall(function()
                ExperienceStateRecordingService:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Stopped)

                if fastFlag then
                    local num8 = var1 / num3
                    num7 = -math.min(math.ceil(4 / math.min(num8, 1)), math.floor((first - minLoadedFrameNumber) / num8))
                    var2 = first + module.fixedStepFrameOffset(num7, var1, num3)
                else
                    var2 = minLoadedFrameNumber
                end
                ExperienceStateRecordingService:SetPlaybackFrame(var2)
            end)
            if not success then
                RunService:UnbindFromRenderStep("ReplaySourceClock")
                reportFailure("failed to start: " .. tostring(result))
                return
            end
            if FFlagExperienceStateReplayUseRecordedCurrentCamera then
                noteFrameApplied()
            end

            bool1 = true
            if first <= var2 then
                bool2 = true
                print(string.format("[SOURCECLOCK] start first=%d last=%d fps=%.6f", first, last, var1))
            end

            return
        end

        local var4

        if fastFlag then
            num7 += 1
            var4 = math.min(last, first + module.fixedStepFrameOffset(num7, var1, num3))
        else
            num6 += arg3
            local var5 = num6 * var1
            var4 = math.min(last, minLoadedFrameNumber + math.floor(var5))
        end
        local playbackCurrentFrame = nil
        local success, result = pcall(function()
            ExperienceStateRecordingService:SetPlaybackFrame(var4)
            playbackCurrentFrame = ExperienceStateRecordingService:GetPlaybackCurrentFrame()
        end)
        if not success then
            RunService:UnbindFromRenderStep("ReplaySourceClock")
            reportFailure("at frame " .. tostring(var4) .. ": " .. tostring(result))
            return
        end

        if playbackCurrentFrame == nil then
            RunService:UnbindFromRenderStep("ReplaySourceClock")
            reportFailure("at frame " .. tostring(var4) .. ": no applied playback frame")
            return
        end

        if FFlagExperienceStateReplayUseRecordedCurrentCamera then
            noteFrameApplied()
        end

        if not bool2 and first <= playbackCurrentFrame then
            bool2 = true
            print(string.format("[SOURCECLOCK] start first=%d last=%d fps=%.6f", first, last, var1))
        end
        if not (last <= var4) then
            return
        end

        RunService:UnbindFromRenderStep("ReplaySourceClock")
        print("[SOURCECLOCK] reached frame=" .. tostring(var4))
        if playbackCurrentFrame ~= last then
            reportFailure(string.format("final scrub requested=%d applied=%d", last, playbackCurrentFrame))

            return
        end

        print("[PLAYBACK] complete frame=" .. tostring(playbackCurrentFrame))
        if callback then
            callback(playbackCurrentFrame)
        end
    end)

    return function()
        if not bool3 then
            bool3 = true
            RunService:UnbindFromRenderStep("ReplaySourceClock")
        end
    end
end

return module
