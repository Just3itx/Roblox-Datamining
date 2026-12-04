-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:41:27Z
-- Luau bytecode version: 14 | Luau type version: 3
local FFlagRobloxSubscriptionProductsDirectFetch = require(script.Parent.FFlagRobloxSubscriptionProductsDirectFetch)
local engineFeature = game:GetEngineFeature("EnableSubscriptionFreeTrialOfferDetails")

return game:DefineFastFlag("RobloxPlusTrialDiscountTiming", false)
    and (engineFeature or FFlagRobloxSubscriptionProductsDirectFetch)
