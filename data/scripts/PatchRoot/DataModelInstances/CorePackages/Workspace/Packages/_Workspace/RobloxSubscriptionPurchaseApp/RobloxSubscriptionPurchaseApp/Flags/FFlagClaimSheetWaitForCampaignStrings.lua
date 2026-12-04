-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:31:53Z
-- Luau bytecode version: 14 | Luau type version: 3
local RobloxSubscriptionPurchaseAppParent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local FFlagTTOnboardingSheet = require(script.Parent.FFlagTTOnboardingSheet)
local FFlagAppIaHomeShowCampaignTab = require(RobloxSubscriptionPurchaseAppParent.SharedFlags).FFlagAppIaHomeShowCampaignTab

return game:DefineFastFlag("ClaimSheetWaitForCampaignStrings", false)
    and FFlagTTOnboardingSheet
    and FFlagAppIaHomeShowCampaignTab
