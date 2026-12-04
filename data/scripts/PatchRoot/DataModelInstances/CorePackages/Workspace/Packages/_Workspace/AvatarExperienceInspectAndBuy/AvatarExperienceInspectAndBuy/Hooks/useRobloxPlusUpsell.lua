-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:21:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local AvatarExperienceInspectAndBuyParent = AvatarExperienceInspectAndBuy.Parent
local React = require(AvatarExperienceInspectAndBuyParent.React)
local RobloxSubscriptionPurchaseApp = require(AvatarExperienceInspectAndBuyParent.RobloxSubscriptionPurchaseApp)
local getAppFeaturePolicies = require(AvatarExperienceInspectAndBuyParent.UniversalAppPolicy).getAppFeaturePolicies
local SignalsReact = require(AvatarExperienceInspectAndBuyParent.SignalsReact)
local useLocalization = require(AvatarExperienceInspectAndBuyParent.Localization).Hooks.useLocalization
local _Types = require(AvatarExperienceInspectAndBuy.Types)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

local FFlagEnablePlusReferralEntrypointTelemetry = require(AvatarExperienceInspectAndBuyParent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry

local function useRobloxPlusUpsell(arg1)
    local var1 = SignalsReact.useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)

    local var2 = useLocalization({ getRobloxPlus = "Feature.RobloxSubscription.Title.GetBlackbird" })

    local onActivated = React.useCallback(function()
        RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
            nil,
            nil,
            nil,
            RobloxSubscriptionPurchaseApp.SurfaceName.AvatarSpawnEffects,
            RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
            nil,
            FFlagEnablePlusReferralEntrypointTelemetry and {
                entrypoint = RobloxSubscriptionPurchaseApp.Entrypoint.InspectAndBuy
            }
                or nil
        )
    end, {})

    return React.useMemo(function(): {onActivated: any, text: any}?
        return if arg1
            and arg1.isPlusExclusive
            and getPriceStatus(arg1) ~= PriceStatus.Owned
            and not (var1 or getAppFeaturePolicies().getDisableBlackbirdEntrypoints()) then {
            text = var2.getRobloxPlus,
            onActivated = onActivated
        } else nil
    end, {
        arg1,
        var1,
        var2,
        onActivated
    })
end
return useRobloxPlusUpsell
