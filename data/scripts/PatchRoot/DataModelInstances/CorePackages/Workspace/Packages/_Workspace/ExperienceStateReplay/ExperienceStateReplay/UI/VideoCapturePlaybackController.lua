-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:02:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local LoadSlices = require(scriptParent.LoadSlices)
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local Players = game:GetService("Players")

local bool1 = game:DefineFastFlag("ExperienceStateReplayResumeNearSliceBoundary", false)
local bool2 = game:DefineFastFlag("ExperienceStateReplayClothingProbe", false)

local FFlagExperienceStateReplayRestoreRecordedClothing = require(scriptParent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)

local FFlagExperienceStateReplaySourceClockPlayback = require(scriptParent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)

local module = {}

local function reportRecordedClothing(num1: number)
    local num2 = 0
    for _, descendant in workspace:GetDescendants() do
        if not descendant:IsA("Humanoid") then
            continue
        end

        local descendantParent = descendant.Parent
        if not (descendantParent and descendantParent:IsA("Model")) then
            continue
        end

        local shirt = descendantParent:FindFirstChildOfClass("Shirt")
        local pants = descendantParent:FindFirstChildOfClass("Pants")
        local humanoidDescription = descendant:FindFirstChildOfClass("HumanoidDescription")
        local success, result = pcall(function()
            return descendant:GetAppliedDescription()
        end)
        print(
            "[CLOTHINGPROBE] frame="
                .. tostring(num1)
                    .. " shirtId="
                        .. tostring(if success and result then result.Shirt else "error")
                            .. " pantsId="
                                .. tostring(if success and result then result.Pants else "error")
                                    .. " recordedShirtId="
                                        .. tostring(if humanoidDescription then humanoidDescription.Shirt else "missing")
                                            .. " recordedPantsId="
                                                .. tostring(if humanoidDescription then humanoidDescription.Pants else "missing")
                                                    .. " shirtTemplate=" .. tostring(if shirt then shirt.ShirtTemplate else "missing") .. " pantsTemplate=" .. tostring(if pants then pants.PantsTemplate else "missing")
        )
        num2 += 1
        if num2 >= 8 then
            break
        end
    end

    print("[CLOTHINGPROBE] frame=" .. tostring(num1) .. " humanoids=" .. tostring(num2))
end

local function isLocalCharacter(character): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    local localPlayer = Players.LocalPlayer
    return not (localPlayer == nil) and localPlayer.Character == character
end

local function restoreRecordedClothing(tbl1)
    for _, descendant in workspace:GetDescendants() do
        if not descendant:IsA("Humanoid") then
            continue
        end
        local descendantParent = descendant.Parent
        if tbl1[descendant] or not (descendantParent and descendantParent:IsA("Model")) then
            continue
        end

        if isLocalCharacter(descendantParent) then
            tbl1[descendant] = true
            print("[CLOTHINGSKIP] reason=local-player")
        else
            local success, result = pcall(function()
                return descendant:GetAppliedDescription()
            end)
            if success and result then
                local shirt = descendantParent:FindFirstChildOfClass("Shirt")
                local pants = descendantParent:FindFirstChildOfClass("Pants")
                local bool3 = result.Shirt > 0 and (shirt == nil or shirt.ShirtTemplate == "")
                local bool4 = result.Pants > 0 and (pants == nil or pants.PantsTemplate == "")

                if bool3 or bool4 then
                    tbl1[descendant] = true
                    task.spawn(function()
                        local success2, result2 = pcall(function()
                            descendant:ApplyDescriptionResetAsync(result)
                        end)
                        print(
                            "[CLOTHINGRESTORE] applied=" .. tostring(success2) .. " mode=reset-with-camera-visibility" .. " shirtId=" .. tostring(result.Shirt) .. " pantsId=" .. tostring(result.Pants) .. " error=" .. tostring(if success2 then "none" else result2)
                        )
                    end)
                end
            end
        end
    end
end

function module.start(tbl1, str1: string, tbl2)
    local var1 = FFlagExperienceStateReplaySourceClockPlayback and string.sub(str1, 1, 4) == "RWS;"
    local loadForCapture = if tbl2 and tbl2.loadForCapture then tbl2.loadForCapture else LoadSlices.loadForCapture

    local var2 = not (tbl2 and tbl2.connectPlaybackStatusUpdated) and function(arg1)
        local connection = ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(arg1)
        return function()
            connection:Disconnect()
        end
    end or tbl2.connectPlaybackStatusUpdated

    local screenGui = tbl1.screenGui
    if screenGui == nil then
        warn("[VIDEOCAPTURE] failed reason=replay GUI is unavailable")
        return
    end

    local bool3 = false
    local bool4 = false
    local bool5 = false
    local num1 = 0
    local num2 = 0
    local var3 = nil
    local num3 = -600
    local num4 = -1
    local num5 = 0
    local tbl3 = {}
    local var4 = not (tbl2 and tbl2.restoreRecordedClothing) and function()
        restoreRecordedClothing(tbl3)
    end or tbl2.restoreRecordedClothing

    local function func1() end
    local var5 = nil
    local var6 = not tbl2 and function()
        return nil
    end or not tbl2.anonymizationFailure and function()
        return nil
    end or tbl2.anonymizationFailure

    local function fail(arg1) -- Luacid: Inlined by compiler; 9 call sites recovered
        if bool3 then
            return
        end
        bool3 = true
        func1()
        if var5 ~= nil then
            var5()
        end
        warn("[VIDEOCAPTURE] failed reason=" .. tostring(arg1))
    end
    local function failIfAnonymizationFailed(): boolean -- Luacid: Inlined by compiler; 4 call sites recovered
        local var7 = var6()
        if var7 == nil then
            return false
        end
        fail("playback anonymization failed: " .. var7)
        return true
    end
    local function finishIfComplete()
        if bool3 or not (bool4 and bool5) then
            return
        end
        local maxLoadedFrameNumber = tbl1.maxLoadedFrameNumber

        if not (if var1 then var3 ~= nil else not (maxLoadedFrameNumber == nil) and (maxLoadedFrameNumber <= num2 or num1 >= 1 and num2 >= maxLoadedFrameNumber - 1)) then
            return
        end

        if failIfAnonymizationFailed() then
            return
        end
        if tbl1.hasSyncedRecordedCamera == nil or not tbl1.hasSyncedRecordedCamera() then
            fail("recorded playback camera was never synchronized")
            return
        end
        bool3 = true
        func1()
        print("[VIDEOCAPTURE] finished frame=" .. tostring(math.floor(num2)))
    end

    local function resumeIfStalled() -- Luacid: Inlined by compiler; 3 call sites recovered
        if bool3 or var1 then
            return
        end
        local maxLoadedFrameNumber = tbl1.maxLoadedFrameNumber

        if bool4
            and (num1 >= 1 or bool1 and num1 >= 0.99)
            and maxLoadedFrameNumber ~= nil
            and num2 < maxLoadedFrameNumber
            and tbl1.SetPlaying ~= nil
        then
            num1 = 0
            tbl1.SetPlaying()
        end
    end

    screenGui.Enabled = false

    if failIfAnonymizationFailed() then
        return
    end
    local success, result = pcall(function(): boolean
        loadForCapture(tbl1, str1, function()
            if bool3 or failIfAnonymizationFailed() then
                return
            end
            if tbl1.activateFollowRecordedCamera then
                tbl1.activateFollowRecordedCamera(var1)
            end

            local maxLoadedFrameNumber = tbl1.maxLoadedFrameNumber
            if maxLoadedFrameNumber == nil or maxLoadedFrameNumber <= 0 then
                fail("maxLoadedFrameNumber is not positive after loading the capture")
                return
            end

            if not var1 and tbl1.SetPlaying == nil then
                fail("replay controls are unavailable after loading the capture")
                return
            end

            func1 = var2(function(arg1, arg2)
                if bool3 or failIfAnonymizationFailed() then
                    return
                end
                num1 = arg1
                num2 = arg2

                if FFlagExperienceStateReplayRestoreRecordedClothing and bool4 and num5 + 60 <= arg2 then
                    num5 = arg2
                    var4()
                end
                if bool2 and num4 < 600 and arg2 >= 600 then
                    num4 = arg2
                    reportRecordedClothing(math.floor(arg2))
                end
                if num3 + 600 <= arg2 then
                    num3 = arg2
                    print("[VIDEOCAPTURE] progress frame=" .. tostring(math.floor(arg2)) .. " percentage=" .. tostring(arg1))
                end

                finishIfComplete()

                local maxLoadedFrameNumber2 = tbl1.maxLoadedFrameNumber
                if not bool3 and maxLoadedFrameNumber2 ~= nil and arg2 < maxLoadedFrameNumber2 - 1 then
                    resumeIfStalled()
                end
            end)

            if bool3 then
                func1()
            end

            bool4 = true
            num5 = math.floor(tbl1.minLoadedFrameNumber or 0)
            if bool2 then
                reportRecordedClothing(math.floor(tbl1.minLoadedFrameNumber or 0))
            end
            if FFlagExperienceStateReplayRestoreRecordedClothing then
                var4()
            end
            print(
                "[VIDEOCAPTURE] started frame="
                    .. tostring(math.floor(tbl1.minLoadedFrameNumber or 0))
                        .. " epochMs=" .. tostring(math.floor(tbl1.minLoadedEpoch or 0)) .. " maxFrame=" .. tostring(math.floor(tbl1.maxLoadedFrameNumber or 0)) .. " maxEpochMs=" .. tostring(math.floor(tbl1.maxLoadedEpoch or 0))
            )
            if var1 then
                var5 = (if tbl2 and tbl2.startSourceClock then tbl2.startSourceClock else require(scriptParent.SourceClockPlaybackDriver).start)(
                    tbl1,
                    function(arg1)
                        num2 = arg1
                        var3 = arg1
                        finishIfComplete()
                    end,
                    fail
                )

                return
            end
            local setPlaying = tbl1.SetPlaying
            if setPlaying then
                setPlaying()
            end
        end, fail, function()
            bool5 = true
            finishIfComplete()
            if not bool3 then
                resumeIfStalled()
            end
        end, function()
            resumeIfStalled()
        end)

        return true
    end)
    if not success then
        fail(result)
    end
end

return module
