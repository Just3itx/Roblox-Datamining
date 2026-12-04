-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:41:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionPurchaseAppParent = RobloxSubscriptionPurchaseApp.Parent
local React = require(RobloxSubscriptionPurchaseAppParent.React)
local _Signals = require(RobloxSubscriptionPurchaseAppParent.Signals)
local SignalsReact = require(RobloxSubscriptionPurchaseAppParent.SignalsReact)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)

local function hasAllStrings(tbl1, tbl2) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, value in tbl2 do
        local var1 = tbl1[value]
        if type(var1) ~= "string" or var1 == "" then
            return false
        end
    end
    return true
end

local function useCampaignStringsLoading(tbl1, tbl2, num1: number)
    local getStringsLoadingStatus = CampaignLocalizations.getStringsLoadingStatus
    local var1 = SignalsReact.useSignalState(getStringsLoadingStatus)
    local bool1 = hasAllStrings(tbl1, tbl2)
    local bool2 = not bool1

    if bool2 then
        if var1 == CampaignStringsLoadingStatus.Ready then
            bool2 = false
        else
            bool2 = var1 ~= CampaignStringsLoadingStatus.Unavailable
        end
    end

    local var2, var3 = React.useState(false)

    React.useEffect(function()
        if var1 ~= CampaignStringsLoadingStatus.Idle or not bool2 then
            return nil
        end
        var3(false)
        local var4 = task.delay(num1, var3, true)
        return function()
            task.cancel(var4)
        end
    end, { var1, bool2, num1 })

    local isLoading = bool2 and (var1 == CampaignStringsLoadingStatus.Pending or not var2)
    return {
        isLoading = isLoading,
        isMissing = not (isLoading or bool1)
    }
end

return useCampaignStringsLoading
