-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:32:05Z
-- Luau bytecode version: 14 | Luau type version: 3
local FFlagRobloxSubscriptionProductsDirectFetch = require(script.Parent.FFlagRobloxSubscriptionProductsDirectFetch)
local engineFeature = game:GetEngineFeature("EnableSubscriptionFreeTrialOfferDetails")

return game:DefineFastFlag("RobloxPlusDynamicFreeTrialLength", false)
    and (engineFeature or FFlagRobloxSubscriptionProductsDirectFetch)
