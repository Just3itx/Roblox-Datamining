-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = {}

local engineFeature = game:GetEngineFeature("DmctPlaybackClientApp")

local FFlagDmctVideoCapturePlaybackClientEnabled = require(script.Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagAnonymizeExperienceStatePlayback = require(script.Parent.Parent.Flags.FFlagAnonymizeExperienceStatePlayback)
local var1 = engineFeature and FFlagDmctVideoCapturePlaybackClientEnabled

if not game:GetEngineFeature("RecordingServicePlaybackApiLua") then
    return tbl1
end

if not engineFeature and game.PlaceId ~= 123012592984338 then
    return tbl1
end

local failureReason

if var1 and FFlagAnonymizeExperienceStatePlayback then
    local playbackAnonymizer = require(script.Parent.PlaybackAnonymizer)
    local success, result = pcall(playbackAnonymizer.start)
    if not success then
        warn("[VIDEOCAPTURE] failed reason=playback anonymizer failed to start: " .. tostring(result))
        return tbl1
    end
    failureReason = playbackAnonymizer.failureReason
else
    failureReason = nil
end

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local scriptParent = script.Parent
tbl1.state = require(scriptParent.PlaybackState).new(false, false, false)

tbl1.screenGui = Instance.new("ScreenGui")
tbl1.screenGui.Parent = RobloxGui

require(scriptParent.CreateControlBar).createControlBar(tbl1)

require(scriptParent.CreateLoadingOverlay).createLoadingOverlay(tbl1)

require(scriptParent.CreateButtonsTime).createButtonsTime(tbl1)

require(scriptParent.CreateScrubber).createScrubber(tbl1)

require(scriptParent.CreateHelpText).createHelpText(tbl1)

require(scriptParent.ControlButtonsTime).setupControl(tbl1)

require(scriptParent.ControlVisibility).setupControl(tbl1)

local LoadSlices = require(scriptParent.LoadSlices)
if not engineFeature then
    LoadSlices.experienceCallback(tbl1)
end

require(scriptParent.ControlScrubber).setupControl(tbl1)

require(scriptParent.ListenPlaybackStatusUpdated).setupListener(tbl1)

require(scriptParent.CreateSpectatorCamera).createSpectatorCamera(tbl1)

if not var1 then
    if engineFeature then
        require(scriptParent.ReplaySelector).create(tbl1, function(arg1)
            LoadSlices.loadGUID(tbl1, arg1)
        end)
    end

    return tbl1
end

local GetFStringPlaybackGuid = require(scriptParent.Parent.Flags.GetFStringPlaybackGuid)
require(scriptParent.VideoCapturePlaybackController).start(
    tbl1,
    GetFStringPlaybackGuid(),
    { anonymizationFailure = failureReason }
)
return tbl1
