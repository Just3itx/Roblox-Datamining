-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:51:20Z
-- Luau bytecode version: 14 | Luau type version: 3
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionPurchaseAppParent = RobloxSubscriptionPurchaseApp.Parent
local _Signals = require(RobloxSubscriptionPurchaseAppParent.Signals)
local SignalsUtils = require(RobloxSubscriptionPurchaseAppParent.SignalsUtils)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)

local getCampaignLocalizations, setCampaignLocalizations = SignalsUtils.createSessionScopedSignal({})
local var3, var4

if FFlagClaimSheetWaitForCampaignStrings then
    var3, var4 = SignalsUtils.createSessionScopedSignal(CampaignStringsLoadingStatus.Idle)
else
    var3 = nil
    var4 = nil
end

return {
    getCampaignLocalizations = getCampaignLocalizations,
    setCampaignLocalizations = setCampaignLocalizations,
    getStringsLoadingStatus = var3,
    setStringsLoadingStatus = var4
}
