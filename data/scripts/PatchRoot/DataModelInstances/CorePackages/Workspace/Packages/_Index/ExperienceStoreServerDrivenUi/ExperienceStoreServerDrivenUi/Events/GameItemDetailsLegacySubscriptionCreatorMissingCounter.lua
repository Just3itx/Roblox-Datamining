-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:22:01Z
-- Luau bytecode version: 14 | Luau type version: 3
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local LoggingProtocol = require(ExperienceStoreServerDrivenUiParent.LoggingProtocol)

local FIntGameItemDetailsTelemetryThrottleHundredthsPercent = require(ExperienceStoreServerDrivenUi.Flags.FIntGameItemDetailsTelemetryThrottleHundredthsPercent)

return {
    eventName = "GameItemDetails_LegacySubscription_CreatorMissing",
    backends = { LoggingProtocol.TelemetryBackends.Counter },
    lastUpdated = { 2026, 11, 18 },
    throttlingPercentage = FIntGameItemDetailsTelemetryThrottleHundredthsPercent,
    description = "Counter incremented when the game item details experiment's control group opens SubscriptionPurchase for a subscription whose creator isn't hydrated on the entry surface, so the page shows a blank provider name. The creator comes from the universe's creatorType and creatorId plus the creator store. A rise means the entry surface stopped hydrating the universe or its creator.",
    links = ""
}
