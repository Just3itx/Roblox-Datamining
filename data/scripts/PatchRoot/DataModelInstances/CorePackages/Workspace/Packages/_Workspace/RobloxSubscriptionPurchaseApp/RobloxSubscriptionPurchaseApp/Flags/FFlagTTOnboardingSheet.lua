-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:41:35Z
-- Luau bytecode version: 14 | Luau type version: 3
local RobloxSubscriptionPurchaseAppParent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent

local FFlagSubscriptionSheetCampaignLocalizations = require(RobloxSubscriptionPurchaseAppParent.SharedFlags).FFlagSubscriptionSheetCampaignLocalizations

return game:DefineFastFlag("TTOnboardingSheet2", false) and FFlagSubscriptionSheetCampaignLocalizations
