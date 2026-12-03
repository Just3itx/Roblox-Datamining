-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:21:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local IAPExperience = script:FindFirstAncestor("IAPExperience")
local IAPExperienceParent = IAPExperience.Parent

local React = require(IAPExperienceParent.React)
local AccountSettingsEntryPoints = require(IAPExperienceParent.AccountSettingsEntryPoints)
local UniversalAppPolicy = require(IAPExperienceParent.UniversalAppPolicy)
local useLocalization = require(IAPExperienceParent.Localization).Hooks.useLocalization

local getAppContext = require(IAPExperience.Utility.getAppContext)

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)
local ManageRecommendationsInputOwner = require(script.Parent.ManageRecommendationsInputOwner)
local _ManageRecommendationsMenuView = require(script.Parent.ManageRecommendationsMenuView)
local ManageRecommendationsSurfaceKey = require(script.Parent.ManageRecommendationsSurfaceKey)

local function getVisibleSurfaceKey(bool1: boolean?)
    if getAppContext() == "IN_EXPERIENCE" then
        if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
            if UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux() then
                return ManageRecommendationsSurfaceKey.InExperience
            end

            return nil
        end

        return nil
    end

    local appFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies()

    if bool1 then
        if appFeaturePolicies.getShowInContextPersonalizedRecommendationsMarketplaceBuyRobux() then
            return ManageRecommendationsSurfaceKey.Marketplace
        end

        return nil
    end

    if appFeaturePolicies.getShowInContextPersonalizedRecommendationsExperienceDetailsBuyRobux() then
        return ManageRecommendationsSurfaceKey.ExperienceDetails
    end

    return nil
end

local function useManageRecommendationsMenuViewModel(bool1: boolean?)
    local surfaceKey = if FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then React.useMemo(function()
        return (getVisibleSurfaceKey(bool1))
    end, { bool1 }) elseif React.useMemo(function()
        return getAppContext() == "IN_EXPERIENCE"
            and UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux()
    end, {}) then ManageRecommendationsSurfaceKey.InExperience else nil

    local bool2 = surfaceKey ~= nil

    local var2 = useLocalization({ label = if bool2 then "Feature.BuyRobux.Action.ContentPersonalization" else nil })

    local isOpen, var4 = React.useState(false)
    local var5, var6 = React.useState(false)
    local isActive = isOpen or var5

    React.useEffect(function()
        ManageRecommendationsInputOwner.setActive(isActive)
    end, { isActive })

    React.useEffect(function()
        return ManageRecommendationsInputOwner.reset
    end, {})

    local onTriggerActivated = React.useCallback(function()
        var4(function(arg1): boolean
            return not arg1
        end)
    end, {})

    local onDismiss = React.useCallback(function()
        var4(false)
    end, {})

    local onItemActivated = React.useCallback(function()
        var4(false)

        var6(true)
        AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
            surfaceKey = surfaceKey,
            onClosed = function()
                var6(false)
            end
        })
    end, { surfaceKey })

    if not bool2 then
        return nil
    end

    return {
        viewProps = {
            label = var2.label or "",
            isOpen = isOpen,
            onTriggerActivated = onTriggerActivated,
            onDismiss = onDismiss,
            onItemActivated = onItemActivated,
            triggerRef = ManageRecommendationsInputOwner.setTrigger
        },
        isActive = isActive
    }
end

return useManageRecommendationsMenuViewModel
