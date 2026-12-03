-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:41:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _Types = require(script.Parent.Types)

local function seconds(num1: number): number -- Luacid: Inlined by compiler; 13 call sites recovered
    return math.max(num1, 0) / 1000
end

local function fraction(num1: number): number -- Luacid: Inlined by compiler; 3 call sites recovered
    return math.max(num1, 0) / 100
end

local num1 = game:DefineFastInt("AXAutoplayWarmUpMs", 300)

local num2 = game:DefineFastInt("AXAutoplayCrossfadeMs", 350)

local num3 = game:DefineFastInt("AXAutoplayTrackBlendMs", 100)

local num4 = game:DefineFastInt("AXAutoplayMinLoopedPlayMs", 2000)

local num5 = game:DefineFastInt("AXAutoplayUnknownLengthPlayMs", 2000)

local num6 = game:DefineFastInt("AXAutoplayAnimationLengthTimeoutMs", 3000)
local num7 = game:DefineFastInt("AXAutoplayAnimationLengthPollMs", 50)

local num8 = game:DefineFastInt("AXAutoplayRequestedAnimationTimeoutMs", 5000)

local num9 = game:DefineFastInt("AXAutoplayFailedTileSkipMs", 0)

local num10 = game:DefineFastInt("AXAutoplaySpinPeriodMs", 5000)
local num11 = game:DefineFastInt("AXAutoplayCameraFieldOfView", 30)

local num12 = game:DefineFastInt("AXAutoplayCameraPitchDegrees", 5)
local num13 = game:DefineFastInt("AXAutoplayCameraYawDegrees", 0)

local num14 = game:DefineFastInt("AXAutoplaySpinFramingPaddingPercent", 105)
local num15 = game:DefineFastInt("AXAutoplayAnimationFramingPaddingPercent", 125)

local num16 = game:DefineFastInt("AXAutoplayRowRefreshMs", 100)

local num17 = game:DefineFastInt("AXAutoplayCarouselMinVisiblePercent", 50)

local num18 = game:DefineFastInt("AXAutoplayRowAdvanceDelayMs", 0)

local num19 = game:DefineFastInt("AXAutoplayStartDelayMs", 250)

local num20 = game:DefineFastInt("AXAutoplayTelemetrySampleRate", 0)
return {
    warmUpSeconds = seconds(num1),
    crossfadeSeconds = seconds(num2),
    trackBlendSeconds = seconds(num3),
    minLoopedPlaySeconds = seconds(num4),
    unknownLengthPlaySeconds = seconds(num5),
    animationLengthTimeoutSeconds = seconds(num6),
    animationLengthPollSeconds = math.max(seconds(num7), 0.01),
    requestedAnimationTimeoutSeconds = seconds(num8),
    failedTileSkipSeconds = seconds(num9),
    spinPeriodSeconds = math.max(seconds(num10), 0.1),
    cameraFieldOfView = math.clamp(num11, 1, 120),
    cameraPitch = math.rad(num12),
    cameraYaw = math.rad(num13),
    spinFramingPadding = fraction(num14),
    animationFramingPadding = fraction(num15),
    rowRefreshSeconds = seconds(num16),
    carouselMinVisibleFraction = fraction(num17),
    rowAdvanceDelaySeconds = seconds(num18),
    startDelaySeconds = seconds(num19),
    telemetrySampleRate = math.clamp(num20, 0, 1000)
}
