-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:02:00Z
-- Luau bytecode version: 14 | Luau type version: 3
local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")

local _createCloudClientOffer = require(CloudClientOffer.createCloudClientOffer)

local FIntLuaAppCloudClientRobloxRealityDemoMinutes = require(CloudClientOffer.Flags.FIntLuaAppCloudClientRobloxRealityDemoMinutes)

local FStringLuaAppCloudClientRobloxRealityName = require(CloudClientOffer.Flags.FStringLuaAppCloudClientRobloxRealityName)

return {
    RobloxReality = {
        title = {
            "Feature.CloudClient.Heading.RobloxRealityOffer",
            productName = FStringLuaAppCloudClientRobloxRealityName
        },
        body = {
            "Feature.CloudClient.Description.RobloxRealityOffer",
            productName = FStringLuaAppCloudClientRobloxRealityName
        },
        features = {
            {
                "Feature.CloudClient.Label.RobloxRealityDemoLength",
                minutes = FIntLuaAppCloudClientRobloxRealityDemoMinutes
            },
            "Feature.CloudClient.Label.RobloxRealityGraphics",
            "Feature.CloudClient.Label.RobloxRealityPlusOnly"
        },
        accept = {
            "Feature.CloudClient.Action.TryRobloxReality",
            productName = FStringLuaAppCloudClientRobloxRealityName
        },
        decline = {
            "Feature.CloudClient.Action.PlayWithoutRobloxReality",
            productName = FStringLuaAppCloudClientRobloxRealityName
        }
    },
    CloudPlay = {
        title = "Feature.CloudClient.Heading.CloudPlayOffer",
        body = "Feature.CloudClient.Description.CloudPlayOffer",
        features = {},
        accept = "Feature.ExperienceDetails.PlayButtonText.Play",
        decline = "Feature.CloudClient.Action.PlayWithoutCloudPlay"
    }
}
