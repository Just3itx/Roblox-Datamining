-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent

local _types = require(scriptParent.types)

local throttlingPercentage = game:DefineFastInt("LuaAppInterstitialAdMeasurementThrottleHundredthsPercent", 10000)

local standardizedFields = { "addOSInfo" }

local function makeConfig(eventName: string, description: string)
    return {
        eventName = eventName,
        backends = { "EventIngest" },
        throttlingPercentage = throttlingPercentage,
        lastUpdated = { 26, 11, 10 },
        description = description
    }
end

local tbl2 = ({})

for value, value2 in {
    ImmersiveAdLoad = "An interstitial ad's video is downloaded and ready to play.",
    ImmersiveAdVideoProgress = "An interstitial ad reached 0 (impression), 25, 50, 75 or 100 percent of its video.",
    ImmersiveAdViewableImpression = "An interstitial ad played on screen for 2 continuous seconds.",
    ImmersiveAdVideoMute = "The user muted an interstitial ad.",
    ImmersiveAdVideoUnmute = "The user unmuted an interstitial ad.",
    ImmersiveAdVideoPause = "The user paused an interstitial ad.",
    ImmersiveAdVideoResume = "The user resumed an interstitial ad.",
    ImmersiveAdClickCTA = "The user tapped a clickable element of an interstitial ad.",
    ImmersiveAdVideoGenericError = "An interstitial ad failed to load, render or play.",
    ImmersiveAdUnload = "An interstitial ad left the screen."
} do
    tbl2[value] = makeConfig(value, value2)
end

local module = {}

function module.fieldsFor(arg1, arg2, arg3, clientEventTimestamp: number)
    local tbl3 = {
        universeid = string.format("%d", arg3.universeId),
        placeid = string.format("%d", arg3.placeId),
        ad_format = "Video2D",
        ad_instance_name = "InterstitialAd",
        client_event_timestamp = clientEventTimestamp,
        encrypted_ad_tracking_data = arg2.trackingData.encryptedAdTrackingData,
        encryption_metadata = arg2.trackingData.encryptionMetadata
    }
    if arg3.playSessionId then
        tbl3.play_session_id = arg3.playSessionId
    end
    for k, field in arg1.fields do
        tbl3[k] = field
    end
    return tbl3
end

function module.createSink(arg1, func1: (...any) -> (...any))
    return function(arg2, arg3, arg4)
        arg1:LogEvent(
            tbl2[arg2.name] or makeConfig(arg2.name, arg2.name),
            {
                standardizedFields = standardizedFields,
                customFields = module.fieldsFor(arg2, arg3, arg4, func1())
            }
        )
    end
end
return module
