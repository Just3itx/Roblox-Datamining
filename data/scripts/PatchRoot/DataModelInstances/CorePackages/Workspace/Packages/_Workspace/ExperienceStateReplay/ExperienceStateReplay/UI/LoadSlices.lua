-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TeleportService = game:GetService("TeleportService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")

local bool1 = game:DefineFastFlag("ExperienceStateReplayPreloadAssets", false)

local FFlagExperienceStateReplaySourceClockPlayback = require(script.Parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)

local module = {}

local Url = game:DefineFastString(
    "ExperienceStateReplayCaptureMetadataUrl",
    "https://apis.roblox.com/data-model-capture-service/v1/GetCaptureMetadataByEngineContextGuid"
)

function debugPrint(_) end

function module.SetLoadedState(arg1, arg2)
    debugPrint(
        "playResult minFrameNumber "
            .. tostring(arg2.minFrameNumber)
                .. " maxFrameNumber "
                    .. tostring(arg2.maxFrameNumber)
                        .. " minEpoch "
                            .. tostring(arg2.minEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(arg2.minEpoch):ToIsoDate()) .. " maxEpoch " .. tostring(arg2.maxEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(arg2.maxEpoch):ToIsoDate())
    )
    arg1.minLoadedFrameNumber = arg2.minFrameNumber
    arg1.maxLoadedFrameNumber = arg2.maxFrameNumber
    arg1.minLoadedEpoch = arg2.minEpoch
    arg1.maxLoadedEpoch = arg2.maxEpoch
    if arg1.minOverallEpoch == nil then
        arg1.minOverallEpoch = arg1.minLoadedEpoch
        arg1.maxOverallEpoch = arg1.maxLoadedEpoch
    elseif arg1.sourceType == Enum.ExperienceStateRecordingLoadSourceType.File then
        arg1.minOverallEpoch = math.min(arg1.minLoadedEpoch, arg1.minOverallEpoch)
        arg1.maxOverallEpoch = math.max(arg1.maxLoadedEpoch, arg1.maxOverallEpoch)
    end

    arg1.loadedLengthSeconds = (arg1.maxLoadedEpoch - arg1.minLoadedEpoch) / 1000

    arg1.overallLengthSeconds = (arg1.maxOverallEpoch - arg1.minOverallEpoch) / 1000

    arg1.replayToLoadedStartSeconds = (arg1.minLoadedEpoch - arg1.minOverallEpoch) / 1000

    debugPrint(
        "minOverallEpoch "
            .. tostring(arg1.minOverallEpoch) .. " maxOverallEpoch " .. tostring(arg1.maxOverallEpoch) .. " overallLengthSeconds " .. tostring(arg1.overallLengthSeconds) .. " loadedLengthSeconds " .. tostring(arg1.loadedLengthSeconds)
    )

    local xScale = arg1.loadedLengthSeconds / arg1.overallLengthSeconds
    arg1.ScrubberLoadProgress.Size = UDim2.new(xScale, 0, 1, 0)
    local xScale2 = arg1.replayToLoadedStartSeconds / arg1.overallLengthSeconds
    arg1.ScrubberLoadProgress.Position = UDim2.new(xScale2, 0, 0, 0)
    debugPrint("loadedPercent " .. tostring(xScale) .. " loadedStartPercent " .. tostring(xScale2))
end

function _getMetadataForUser(arg1)
    local var1 = ExperienceStateRecordingService:ListRecordingsAsync(arg1, "")

    print(var1)
end

function module.decodeCaptureMetadata(input: string)
    local var1 = HttpService:JSONDecode(input)
    local metadata = var1 and var1.metadata
    if type(metadata) ~= "table" then
        error("capture metadata response has no metadata object")
    end

    local var2 = tonumber(metadata.placeId)
    local var3 = tonumber(metadata.placeVersion)
    local recordingStartUtcTime = metadata.recordingStartUtcTime
    local recordingEndUtcTime = metadata.recordingEndUtcTime
    if var2 == nil or var3 == nil then
        error("capture metadata is missing placeId/placeVersion")
    end

    return var2, var3, recordingStartUtcTime, recordingEndUtcTime
end

function getMetadataForGuid(engineContextGuid, callback, callback2, arg1)
    local tbl1 = {
        Url = Url,
        Method = "POST",
        Body = HttpService:JSONEncode({ engineContextGuid = engineContextGuid }),
        Headers = { ["Content-Type"] = "application/json", Accept = "application/json" }
    }

    local function fail(str2: string) -- Luacid: Inlined by compiler; 3 call sites recovered
        if callback2 ~= nil then
            callback2(str2)
            return
        end
        warn(str2)
    end

    return (arg1 or function(options, arg2)
        return HttpService:RequestInternal(options):Start(arg2)
    end)(tbl1, function(arg2, arg3)
        if not arg2 then
            local str2 = "Failed to get metadata for GUID: " .. tostring(engineContextGuid) .. " Error: " .. tostring(arg3 and arg3.Status)
            if callback2 ~= nil then
                fail(str2)
                return nil
            end

            warn(str2)
            for k, value in pairs(arg3) do
                print(k, value)
            end

            return nil
        end

        if callback2 == nil then
            print(arg3.Body)
            local metadata = HttpService:JSONDecode(arg3.Body).metadata
            callback(tonumber(metadata.placeId), tonumber(metadata.placeVersion))
            return nil
        end

        local success, result, result2, result3, result4 = pcall(module.decodeCaptureMetadata, arg3.Body)
        if not success then
            fail("Failed to decode metadata for GUID " .. tostring(engineContextGuid) .. ": " .. tostring(result))
            return nil
        end

        local success2, result5 = pcall(callback, result, result2, result3, result4)
        if not success2 then
            fail("Failed to process metadata for GUID " .. tostring(engineContextGuid) .. ": " .. tostring(result5))
        end

        return nil
    end)
end

module.getMetadataForGuid = getMetadataForGuid

local function reportCaptureLoadFailure(arg1, arg2, callback) -- Luacid: Inlined by compiler; 8 call sites recovered
    arg1.LoadingOverlay.Visible = false
    arg1.state.Loading = false
    warn(arg2)
    if callback ~= nil then
        callback(arg2)
    end
end

local function setLoading(arg1, loading: boolean) -- Luacid: Inlined by compiler; 11 call sites recovered
    arg1.LoadingOverlay.Visible = loading
    arg1.state.Loading = loading
end

local function resetReplayState(arg1) -- Luacid: Inlined by compiler; 5 call sites recovered
    arg1.minLoadedFrameNumber = 0
    arg1.maxLoadedFrameNumber = 0
    arg1.minLoadedEpoch = 0
    arg1.maxLoadedEpoch = 0
    arg1.minOverallEpoch = nil
    arg1.maxOverallEpoch = nil
    arg1.nextSliceToLoad = nil
    arg1.noncontiguousSliceToLoad = nil
end

local function prepareReplay(arg1, recordingsToPlayback, placeUrl, sourceType) -- Luacid: Inlined by compiler; 3 call sites recovered
    setLoading(arg1, true)
    resetReplayState(arg1)
    arg1.recordingsToPlayback = recordingsToPlayback
    arg1.placeURL = placeUrl
    arg1.sourceType = sourceType
end

function module.loadGUIDSlices(_, arg1, _, _)
    local metadataForGuid = getMetadataForGuid(arg1)
    print(metadataForGuid)
end

function module.loadGUID(arg1, arg2, callback, arg3, callback2, arg4, arg5)
    debugPrint("Loading slices for GUID: " .. tostring(arg2))
    local var1 = if arg5 and arg5.recordingService then arg5.recordingService else ExperienceStateRecordingService
    local spawn = if arg5 and arg5.spawn then arg5.spawn else task.spawn
    local var2 = if arg5 and arg5.setLoadedState then arg5.setLoadedState else module.SetLoadedState
    local getMetadataForGuid = if arg5 and arg5.getMetadataForGuid then arg5.getMetadataForGuid else getMetadataForGuid
    local loadSlicesAfterFirst = if arg5 and arg5.loadSlicesAfterFirst then arg5.loadSlicesAfterFirst else module.loadSlicesAfterFirst

    getMetadataForGuid(arg2, function(arg6, arg7, arg8, arg9)
        debugPrint("Received metadata - PlaceId: " .. tostring(arg6) .. " PlaceVersion: " .. tostring(arg7))
        if callback ~= nil and (type(arg8) ~= "string" or type(arg9) ~= "string") then
            error("capture metadata is missing recording timestamps")
        end

        local var3 = if callback == nil then "2024-12-10T00:20:14.556Z" elseif type(arg8) ~= "string" then "2024-12-10T00:20:14.556Z" else arg8

        local var4 = if callback == nil then "2026-12-18T00:25:59.412Z" elseif type(arg9) ~= "string" then "2026-12-18T00:25:59.412Z" else arg9

        local var5 = var1:ListCaptureURLsAsync(arg2, var3, var4)
        local placeFileUrlAsync = var1:GetPlaceFileURLAsync(arg7, arg6)

        prepareReplay(arg1, var5.urls, placeFileUrlAsync, Enum.ExperienceStateRecordingLoadSourceType.S3Url)

        for value, value2 in arg1.recordingsToPlayback do
            debugPrint("Recording " .. tostring(value) .. " " .. value2)
        end

        spawn(function()
            local success, result = pcall(function()
                local playbackAsyncResult = var1:LoadPlaybackAsync(
                    arg1.recordingsToPlayback[1],
                    arg1.placeURL,
                    Enum.ExperienceStateRecordingLoadMode.NewReplay,
                    arg1.sourceType
                )
                var2(arg1, playbackAsyncResult)
                arg1.nextSliceToLoad = 2
                setLoading(arg1, false)
                if callback ~= nil then
                    callback()
                else
                    arg1.ControlButtons(arg1.PlayButton)
                end

                if #arg1.recordingsToPlayback == 1 and callback2 ~= nil then
                    callback2()
                    return
                end
                spawn(function()
                    loadSlicesAfterFirst(arg1, callback2, arg3, arg4)
                end)
            end)

            if success then
                return
            end

            local str2 = "Failed to load initial slice because " .. tostring(result)
            arg1.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
            if arg3 ~= nil then
                reportCaptureLoadFailure(arg1, str2, arg3)
                return
            end
            warn(str2)
        end)
    end, arg3 ~= nil and function(arg6)
        reportCaptureLoadFailure(arg1, arg6, arg3)
    end or nil)
end

function module.preloadAssets(arg1)
    local tbl1 = {}
    local var1 = not (arg1 and arg1.roots) and { workspace, Players } or arg1.roots
    local var2 = if arg1 and arg1.contentProvider then arg1.contentProvider else ContentProvider

    for _, value in var1 do
        for _, descendant in value:GetDescendants() do
            if descendant:IsA("MeshPart")
                or descendant:IsA("ImageLabel")
                or descendant:IsA("ImageButton")
                or descendant:IsA("Decal")
                or descendant:IsA("Texture")
                or descendant:IsA("SpecialMesh")
                or descendant:IsA("Sound")
                or descendant:IsA("ParticleEmitter")
                or descendant:IsA("Beam")
            then
                table.insert(tbl1, descendant)
            end
        end
    end

    if #tbl1 > 0 then
        print("[PreloadAsync] preloading " .. tostring(#tbl1) .. " asset instances")
        var2:PreloadAsync(tbl1)
        print("[PreloadAsync] completed")
    end
end

function module.loadFileForCapture(arg1, dir, callback, callback2, sliceCount, arg2)
    local var1 = if arg2 and arg2.recordingService then arg2.recordingService else ExperienceStateRecordingService
    local spawn = if arg2 and arg2.spawn then arg2.spawn else task.spawn
    local var2 = if arg2 and arg2.setLoadedState then arg2.setLoadedState else module.SetLoadedState
    local preloadAssets = if arg2 and arg2.preloadAssets then arg2.preloadAssets else module.preloadAssets
    prepareReplay(arg1, nil, nil, Enum.ExperienceStateRecordingLoadSourceType.File)
    if sliceCount == nil then
        reportCaptureLoadFailure(arg1, "FILE capture source is missing its exact slice count", callback2)
        return
    end

    if sliceCount <= 0 then
        reportCaptureLoadFailure(
            arg1,
            "FILE capture source has invalid slice count " .. tostring(sliceCount) .. "; expected a positive integer",
            callback2
        )
        return
    end

    local function finishCapture() -- Luacid: Inlined by compiler; 1 call site recovered
        if bool1 then
            preloadAssets()
        end
        setLoading(arg1, false)
        callback()
    end

    spawn(function()
        local str2 = "load local DMR"
        local success, result = pcall(function()
            local num1 = 0

            while num1 < sliceCount do
                local str3 = string.format("%s/slices/slice_%02d.dmct", dir, num1)
                str2 = "load DMR slice " .. str3
                local playbackAsyncResult = var1:LoadPlaybackAsync(
                    str3,
                    nil,
                    if num1 == 0 then Enum.ExperienceStateRecordingLoadMode.NewReplay else Enum.ExperienceStateRecordingLoadMode.ContiguousSlice,
                    arg1.sourceType
                )
                str2 = "update loaded state for " .. str3
                var2(arg1, playbackAsyncResult)
                num1 += 1
            end
            str2 = "finish local DMR capture load"
            finishCapture()
        end)

        if not success then
            reportCaptureLoadFailure(arg1, "Failed to " .. str2 .. " because " .. tostring(result), callback2)
        end
    end)
end

function module.loadRwsForCapture(arg1, dir, callback, callback2, arg2)
    local var1 = if arg2 and arg2.recordingService then arg2.recordingService else ExperienceStateRecordingService
    local spawn = if arg2 and arg2.spawn then arg2.spawn else task.spawn
    local var2 = if arg2 and arg2.setLoadedState then arg2.setLoadedState else module.SetLoadedState
    local preloadAssets = if arg2 and arg2.preloadAssets then arg2.preloadAssets else module.preloadAssets
    local sourceType = if arg2 and arg2.rwsSourceType then arg2.rwsSourceType else Enum.ExperienceStateRecordingLoadSourceType.Rws

    if dir == "" then
        reportCaptureLoadFailure(arg1, "RWS capture source has an empty directory", callback2)
        return
    end

    prepareReplay(arg1, { dir }, nil, sourceType)
    spawn(function()
        local success, result = pcall(function()
            local playbackAsyncResult = var1:LoadPlaybackAsync(dir, nil, Enum.ExperienceStateRecordingLoadMode.NewReplay, arg1.sourceType)

            var2(arg1, playbackAsyncResult)
            if bool1 then
                preloadAssets()
            end
            setLoading(arg1, false)
            callback()
        end)
        if not success then
            reportCaptureLoadFailure(arg1, "Failed to load local RWS capture because " .. tostring(result), callback2)
        end
    end)
end

function module.loadForCapture(arg1, arg2, callback, callback2, callback3, arg3)
    local var1 = require(script.Parent.ResolveReplaySource).resolve(arg2)
    if var1.kind == "rws" then
        if not FFlagExperienceStateReplaySourceClockPlayback then
            callback2("RWS capture source requires source-clock playback")
            return
        end
        module.loadRwsForCapture(arg1, var1.dir, function()
            callback3()
            callback()
        end, callback2)

        return
    elseif var1.kind == "file" then
        module.loadFileForCapture(arg1, var1.dir, function()
            callback3()
            callback()
        end, callback2, var1.sliceCount)

        return
    end
    module.loadGUID(arg1, var1.guid, function()
        if bool1 then
            module.preloadAssets()
        end
        callback()
    end, callback2, function()
        callback3()
    end, arg3)
end

function module.experienceCallback(arg1)
    local localPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()

    if not localPlayerTeleportData then
        return
    end

    if localPlayerTeleportData.directGuid then
        module.loadGUID(arg1, localPlayerTeleportData.directGuid)
        return
    end
    debugPrint("No direct GUID found in teleport data, falling back to loading slices")
    module.loadSlices(arg1)
end

function module.loadSlices(arg1)
    setLoading(arg1, true)
    resetReplayState(arg1)
    local localPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
    arg1.recordingsToPlayback = { "/path/to/default/file" }

    arg1.sourceType = Enum.ExperienceStateRecordingLoadSourceType.File

    if localPlayerTeleportData then
        arg1.recordingsToPlayback = localPlayerTeleportData.captureURLs
        if localPlayerTeleportData.startTime then
            arg1.minOverallEpoch = localPlayerTeleportData.startTime.UnixTimestampMillis
        end
        if localPlayerTeleportData.endTime then
            arg1.maxOverallEpoch = localPlayerTeleportData.endTime.UnixTimestampMillis
        end

        arg1.sourceType = Enum.ExperienceStateRecordingLoadSourceType:FromValue(localPlayerTeleportData.sourceType)
        arg1.placeURL = localPlayerTeleportData.placeURL
    end

    for value, value2 in arg1.recordingsToPlayback do
        debugPrint("Recording " .. tostring(value) .. " " .. value2)
    end

    task.spawn(function()
        local success, result = pcall(function()
            local playbackAsyncResult = ExperienceStateRecordingService:LoadPlaybackAsync(
                arg1.recordingsToPlayback[1],
                arg1.placeURL,
                Enum.ExperienceStateRecordingLoadMode.NewReplay,
                arg1.sourceType
            )
            module.SetLoadedState(arg1, playbackAsyncResult)
            arg1.nextSliceToLoad = 2
            setLoading(arg1, false)
            arg1.ControlButtons(arg1.PlayButton)

            task.spawn(module.loadSlicesAfterFirst, arg1)
        end)
        if not success then
            arg1.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
            warn("Failed to load initial slice because " .. tostring(result))
        end
    end)
end

function module.loadSlicesAfterFirst(arg1, callback, arg2, callback2, arg3)
    local var1 = if arg3 and arg3.recordingService then arg3.recordingService else ExperienceStateRecordingService
    local wait = if arg3 and arg3.wait then arg3.wait else task.wait
    local var2 = if arg3 and arg3.setLoadedState then arg3.setLoadedState else module.SetLoadedState

    local success, result = pcall(function()
        local num1 = 0

        while true do
            wait(1)

            if callback ~= nil and arg1.nextSliceToLoad > #arg1.recordingsToPlayback then
                break
            end

            if arg1.noncontiguousSliceToLoad ~= nil then
                local var3 = arg1.recordingsToPlayback[arg1.noncontiguousSliceToLoad]
                debugPrint("loading noncontiguous " .. tostring(arg1.noncontiguousSliceToLoad) .. " url " .. var3)

                local playbackAsyncResult = var1:LoadPlaybackAsync(var3, nil, Enum.ExperienceStateRecordingLoadMode.NoncontiguousSlice, arg1.sourceType)

                var2(arg1, playbackAsyncResult)

                local var4 = (arg1.playbackSecondToFetch - arg1.replayToLoadedStartSeconds) / arg1.loadedLengthSeconds
                var1:SetPlaybackPercentage(var4)

                setLoading(arg1, false)

                arg1.nextSliceToLoad = arg1.noncontiguousSliceToLoad + 1
                arg1.noncontiguousSliceToLoad = nil
                num1 = 0
            elseif arg1.nextSliceToLoad <= #arg1.recordingsToPlayback and num1 >= 4 then
                local var3 = arg1.recordingsToPlayback[arg1.nextSliceToLoad]
                debugPrint("loading contiguous " .. tostring(arg1.nextSliceToLoad) .. " url " .. var3)

                local playbackAsyncResult = var1:LoadPlaybackAsync(var3, nil, Enum.ExperienceStateRecordingLoadMode.ContiguousSlice, arg1.sourceType)

                var2(arg1, playbackAsyncResult)

                local var4 = arg1
                var4.nextSliceToLoad += 1
                if callback2 == nil then
                    num1 = 0
                else
                    callback2()
                    num1 = 0
                end
            else
                num1 += 1
            end
        end

        callback()
    end)

    if success then
        return
    end

    local str2 = "Failed to load later slice because " .. tostring(result)
    arg1.LoadingLabel.Text = "Failed To Load Later Slice, See Logs"
    if arg2 ~= nil then
        reportCaptureLoadFailure(arg1, str2, arg2)
        return
    end

    warn(str2)
end

function module.loadNoncontiguousSlice(arg1, arg2)
    if arg1.noncontiguousSliceToLoad ~= nil then
        warn("skipping non-contiguous slice load as still waiting for last jump")
    end

    arg1.LoadingOverlay.Visible = true
    arg1.state.Loading = true

    local playbackSecondToFetch = arg2 * arg1.overallLengthSeconds
    local num1 = math.floor(playbackSecondToFetch / 60)
    arg1.noncontiguousSliceToLoad = math.min(num1 + 1, #arg1.recordingsToPlayback)
    arg1.playbackSecondToFetch = playbackSecondToFetch
    debugPrint(
        "percentOverallLength " .. tostring(arg2) .. " playbackSecondToFetch " .. tostring(playbackSecondToFetch) .. " playbackMinuteToFetch " .. tostring(num1) .. " nextSliceToLoad " .. tostring(arg1.nextSliceToLoad)
    )
end

return module
