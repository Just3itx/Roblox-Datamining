-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:51:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local getFreeTrialOffer = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)

local function isRobloxSubscriptionProductFreeTrial(arg1): boolean
    return getFreeTrialOffer(arg1) ~= nil
end

return isRobloxSubscriptionProductFreeTrial
