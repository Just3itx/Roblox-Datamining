-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:22:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")

local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

local function resetPerFlowState()
    RobloxSubscriptionStore.get().setMembershipConfigSnapshot(nil)
end

return resetPerFlowState
